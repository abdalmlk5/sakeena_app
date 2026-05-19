import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/services/location_cache_service.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/services/prayer_cache_service.dart';
import '../../../../core/utils/app_keys.dart';
import '../../../../core/utils/app_strings.dart';
import '../../data/models/prayer_notif_settings_model.dart';
import '../../data/models/prayer_times_model.dart';
import '../../domain/entities/prayer_notif_settings_entity.dart';
import '../../domain/entities/prayer_times_entity.dart';
import '../../domain/usecases/get_location_usecase.dart';
import '../../domain/usecases/get_prayer_times_usecase.dart';
import 'prayer_state.dart';

@injectable
class PrayerCubit extends Cubit<PrayerState> {
  final GetPrayerTimesUseCase _getPrayerTimes;
  final GetLocationUseCase _getLocationUseCase;
  final NotificationService _notifService;
  final PrayerCacheService _cacheService;
  final LocationCacheService _locationCacheService;
  final SharedPreferences _prefs;

  Timer? _ticker;
  final ValueNotifier<PrayerDisplayInfo?> displayInfoNotifier = ValueNotifier(
    null,
  );
  PrayerName? _lastPrayer;

  final StreamController<LocationChangedEvent> _locationChangedController =
      StreamController<LocationChangedEvent>.broadcast();
  Stream<LocationChangedEvent> get locationChangedStream =>
      _locationChangedController.stream;

  final StreamController<String> _errorController =
      StreamController<String>.broadcast();
  Stream<String> get errorMessageStream => _errorController.stream;

  PrayerCubit(
    this._getPrayerTimes,
    this._getLocationUseCase,
    this._notifService,
    this._cacheService,
    this._locationCacheService,
    this._prefs,
  ) : super(
        _computeInitialState(_locationCacheService, _cacheService, _prefs),
      ) {
    // If we started with a loaded state, initialize display info and ticker immediately
    if (state is PrayerLoaded) {
      final loaded = state as PrayerLoaded;
      final info = loaded.today.getDisplayInfo();
      _lastPrayer = info.prayer;
      displayInfoNotifier.value = info;
      _startTicker();
    }
    // Always call initLocation to handle background updates or required manual selection
    initLocation();
  }

  static PrayerState _computeInitialState(
    LocationCacheService locService,
    PrayerCacheService prayerService,
    SharedPreferences prefs,
  ) {
    final cachedLoc = locService.getSaved();
    final savedMethod = prefs.getInt(AppKeys.calculationMethodKey) ?? 3;

    if (cachedLoc != null &&
        prayerService.isCacheValid(
          lat: cachedLoc.lat,
          lng: cachedLoc.lng,
          method: savedMethod,
        )) {
      final today = prayerService.getTodayFromCache();
      final month = prayerService.getMonthFromCache();

      if (today != null) {
        final settings = _loadAllSettingsSyncStatic(prefs);
        return PrayerLoaded(
          today: today,
          month: month,
          cityName: cachedLoc.cityName,
          notifSettings: settings,
          lastUpdate: DateTime.now(),
        );
      }
    }
    return PrayerInitial();
  }

  Future<void> initLocation() async {
    // Allow the constructor to finish and listeners to subscribe
    await Future.delayed(Duration.zero);

    /// المبدأ الأساسي: الكاش أولاً دايماً.
    /// لا نتصل بـ GPS ولا بـ API إلا لو اضطررنا.
    ///
    /// ترتيب الأولوية:
    /// 1. Hive cache صالح + موقع محفوظ → اعرض فوراً
    /// 2. موقع manual محفوظ + Hive منتهي → حمّل بدون GPS call
    /// 3. GPS محفوظ وطازج + Hive منتهي → حمّل بدون GPS call جديد
    /// 4. GPS قديم → جيب GPS جديد ثم حمّل
    /// 5. أول مرة / manual بدون مدينة → اطلب من المستخدم

    // ─── Guard 1: manual بدون مدينة ───
    if (_locationCacheService.isManualModeWithoutCity()) {
      emit(PrayerManualLocationRequired());
      return;
    }

    // ─── Guard 2: عندنا موقع محفوظ ───
    final cached = _locationCacheService.getSaved();
    if (cached != null) {
      // ─── الكاش صالح؟ → اعرض فوراً بدون أي call ───
      if (_cacheService.isCacheValid(
        lat: cached.lat,
        lng: cached.lng,
        method: _getSavedMethod(),
      )) {
        final today = _cacheService.getTodayFromCache();
        final month = _cacheService.getMonthFromCache();
        if (today != null && month.isNotEmpty) {
          final settings = _loadAllSettingsSync();
          emit(
            PrayerLoaded(
              today: today.toEntity(),
              month: month.map((m) => m.toEntity()).toList(),
              cityName: cached.cityName,
              notifSettings: settings,
              lastUpdate: DateTime.now(),
            ),
          );
          _startTicker();
          // في الخلفية فقط: تحقق لو محتاج تحمّل الشهر الجاي
          unawaited(
            _checkAndPrefetchNextMonth(
              cached.lat,
              cached.lng,
              cached.cityName,
              _getSavedMethod(),
            ),
          );
          return; // ✅ خلاص، مش محتاج حاجة تانية
        }
      }

      // ─── الكاش منتهي لكن الموقع موجود ───
      // لو manual أو GPS طازج: استخدم الموقع المحفوظ (لا GPS call)
      if (cached.mode == 'manual' ||
          _locationCacheService.isGPSLocationFresh()) {
        await loadPrayerTimes(
          lat: cached.lat,
          lng: cached.lng,
          cityName: cached.cityName,
          calcMethod: _getSavedMethod(),
        );
        return;
      }
    }

    // ─── Guard 3: GPS قديم أو أول مرة ───
    // فقط هنا بنكلّم الـ GPS
    emit(PrayerLoading());
    final locationResult = await _getLocationUseCase();
    locationResult.fold((failure) => emit(PrayerError(failure.message, true)), (
      location,
    ) async {
      await _locationCacheService.save(
        lat: location.latitude,
        lng: location.longitude,
        cityName: location.cityName,
        mode: 'gps',
      );
      await loadPrayerTimes(
        lat: location.latitude,
        lng: location.longitude,
        cityName: location.cityName,
        calcMethod: _getSavedMethod(),
      );
    });
  }

  Future<void> loadPrayerTimes({
    required double lat,
    required double lng,
    required String cityName,
    int? calcMethod,
    bool forceRefresh = false,
  }) async {
    final now = DateTime.now();
    final effectiveMethod = calcMethod ?? _getSavedMethod();

    if (!forceRefresh &&
        _cacheService.isCacheValid(
          lat: lat,
          lng: lng,
          method: effectiveMethod,
        )) {
      final cachedMonth = _cacheService.getMonthFromCache();
      final today = _cacheService.getTodayFromCache();

      if (today != null) {
        final settings = _loadAllSettingsSync();
        _emitLoaded(today, cachedMonth, cityName, settings);
        _checkAndPrefetchNextMonth(lat, lng, cityName, effectiveMethod);
        return;
      }
    }

    final oldData = _cacheService.getTodayFromCache();
    if (state is! PrayerLoaded || forceRefresh) {
      emit(PrayerLoading());
    }

    final result = await _getPrayerTimes(
      GetPrayerTimesParams(
        latitude: lat,
        longitude: lng,
        calculationMethod: effectiveMethod,
        year: now.year,
        month: now.month,
      ),
    );

    await result.fold(
      (failure) async {
        if (state is PrayerLoading) {
          emit(PrayerCacheExpiredNoInternet(lastKnownToday: oldData));
        }
      },
      (month) async {
        try {
          final today = month.firstWhere(
            (t) => t.date.day == now.day && t.date.month == now.month,
          );

          await _cacheService.saveMonth(
            times: month.map((e) => PrayerTimesModel.fromEntity(e)).toList(),
            lat: lat,
            lng: lng,
            method: effectiveMethod,
            year: now.year,
            month: now.month,
          );

          final settings = _loadAllSettingsSync();
          _emitLoaded(today, month, cityName, settings);
          _notifService.scheduleAll(month: month, settings: settings);

          await _cacheService.clearExpiredData();
          _checkAndPrefetchNextMonth(lat, lng, cityName, effectiveMethod);
        } catch (e) {
          if (state is PrayerLoading) {
            emit(PrayerError(e.toString()));
          }
        }
      },
    );
  }

  void _emitLoaded(
    PrayerTimesEntity today,
    List<PrayerTimesEntity> month,
    String cityName,
    Map<PrayerName, PrayerNotifSettingsEntity> settings,
  ) {
    final info = today.getDisplayInfo();
    _lastPrayer = info.prayer;
    displayInfoNotifier.value = info;

    if (!isClosed) {
      emit(
        PrayerLoaded(
          today: today,
          month: month,
          cityName: cityName,
          notifSettings: settings,
          lastUpdate: DateTime.now(),
        ),
      );
    }
    _startTicker();
  }

  Map<PrayerName, PrayerNotifSettingsEntity> _loadAllSettingsSync() {
    return _loadAllSettingsSyncStatic(_prefs);
  }

  static Map<PrayerName, PrayerNotifSettingsEntity> _loadAllSettingsSyncStatic(
    SharedPreferences prefs,
  ) {
    final Map<PrayerName, PrayerNotifSettingsEntity> result = {};
    const prayers = [
      PrayerName.fajr,
      PrayerName.dhuhr,
      PrayerName.asr,
      PrayerName.maghrib,
      PrayerName.isha,
    ];

    final defaultAdhan = prefs.getBool(AppKeys.notifAdhanKey) ?? true;
    final defaultPreAdhan = prefs.getBool(AppKeys.notifPreAdhanKey) ?? false;
    final defaultIqama = prefs.getBool(AppKeys.notifIqamaKey) ?? false;

    for (var prayer in prayers) {
      final jsonStr = prefs.getString(
        '${AppKeys.notifSettingsPrefixKey}${prayer.name}',
      );
      if (jsonStr != null) {
        try {
          result[prayer] = PrayerNotifSettingsModel.fromJson(
            Map<String, dynamic>.from(json.decode(jsonStr)),
          );
        } catch (e) {
          result[prayer] = _createDefaultSettingsStatic(
            prayer,
            defaultAdhan,
            defaultPreAdhan,
            defaultIqama,
          );
        }
      } else {
        result[prayer] = _createDefaultSettingsStatic(
          prayer,
          defaultAdhan,
          defaultPreAdhan,
          defaultIqama,
        );
      }
    }
    return result;
  }

  static PrayerNotifSettingsEntity _createDefaultSettingsStatic(
    PrayerName prayer,
    bool adhan,
    bool preAdhan,
    bool iqama,
  ) {
    return PrayerNotifSettingsEntity(
      prayer: prayer,
      adhanEnabled: adhan,
      preAdhanEnabled: preAdhan,
      preAdhanMinutes: 10,
      iqamaEnabled: iqama,
      iqamaMinutes: 15,
    );
  }

  Future<void> _checkAndPrefetchNextMonth(
    double lat,
    double lng,
    String cityName,
    int method,
  ) async {
    if (!_cacheService.shouldPrefetchNextMonth()) return;
    if (_cacheService.isNextMonthCached()) return;

    log(
      'Background Download: Starting to prefetch prayer times for next month...',
      name: 'PrayerCubit',
    );

    if (state is PrayerLoaded) {
      final loaded = state as PrayerLoaded;
      if (!isClosed) {
        emit(
          PrayerPrefetchingBackground(
            today: loaded.today,
            month: loaded.month,
            cityName: loaded.cityName,
            notifSettings: loaded.notifSettings,
            lastUpdate: loaded.lastUpdate,
          ),
        );
      }
    }

    final nextMonthDate = DateTime(
      DateTime.now().year,
      DateTime.now().month + 1,
      1,
    );
    final result = await _getPrayerTimes(
      GetPrayerTimesParams(
        latitude: lat,
        longitude: lng,
        calculationMethod: method,
        year: nextMonthDate.year,
        month: nextMonthDate.month,
      ),
    );

    await result.fold(
      (failure) async {
        log(
          'Background Download: Failed to prefetch next month. Error: $failure. Will retry on next app launch.',
          name: 'PrayerCubit',
        );
        if (state is PrayerPrefetchingBackground) _revertFromPrefetching();
      },
      (nextMonthTimes) async {
        if (nextMonthTimes.isEmpty) {
          log(
            'Background Download: Success but received empty list. Will retry later.',
            name: 'PrayerCubit',
          );
          if (state is PrayerPrefetchingBackground) _revertFromPrefetching();
          return;
        }

        final models = nextMonthTimes
            .map((e) => PrayerTimesModel.fromEntity(e))
            .toList();
        final approxSize = jsonEncode(models).length / 1024;

        log(
          'Background Download: Successfully fetched ${nextMonthTimes.length} days for next month (${approxSize.toStringAsFixed(2)} KB).',
          name: 'PrayerCubit',
        );
        await _cacheService.appendTimes(models);
        log(
          'Background Download: Cache updated successfully.',
          name: 'PrayerCubit',
        );
        if (state is PrayerPrefetchingBackground) _revertFromPrefetching();
      },
    );
  }

  void _revertFromPrefetching() {
    if (state is PrayerPrefetchingBackground) {
      final p = state as PrayerPrefetchingBackground;
      if (!isClosed) {
        emit(
          PrayerLoaded(
            today: p.today,
            month: p.month,
            cityName: p.cityName,
            notifSettings: p.notifSettings,
            lastUpdate: p.lastUpdate,
          ),
        );
      }
    }
  }

  Future<void> onPullToRefresh() async {
    if (state is! PrayerLoaded) return;
    final cached = _locationCacheService.getSaved();
    if (cached == null) return;

    // ── GPS Mode: جيب الموقع الجديد أولاً ──
    final locationResult = await _getLocationUseCase();
    await locationResult.fold(
      (failure) async {
        // فشل الـ GPS أو غير مفعّل: نفّذ refresh عادي للموقع القديم
        await loadPrayerTimes(
          lat: cached.lat,
          lng: cached.lng,
          cityName: cached.cityName,
          calcMethod: _getSavedMethod(),
          forceRefresh: true,
        );
      },
      (newLocation) async {
        final double distanceInMeters = Geolocator.distanceBetween(
          cached.lat,
          cached.lng,
          newLocation.latitude,
          newLocation.longitude,
        );
        final double distanceInKm = distanceInMeters / 1000;

        // الـ threshold بيختلف حسب الـ mode
        final double threshold = cached.mode == 'manual'
            ? AppKeys.manualLocationAlertDistanceKm
            : 11.0; // ~0.1 degree

        if (distanceInKm < threshold) {
          // الموقع لم يتغير بشكل ملحوظ — حدّث صامتاً
          await loadPrayerTimes(
            lat: cached.lat,
            lng: cached.lng,
            cityName: cached.cityName,
            calcMethod: _getSavedMethod(),
            forceRefresh: true,
          );
          return;
        }

        // الموقع اتغير — ابعت event للـ UI عبر Stream
        _locationChangedController.add(
          LocationChangedEvent(
            oldCity: cached.cityName,
            newCity: newLocation.cityName,
            newLat: newLocation.latitude,
            newLng: newLocation.longitude,
          ),
        );
      },
    );
  }

  Future<void> confirmLocationChange({
    required double newLat,
    required double newLng,
    required String newCity,
  }) async {
    final now = DateTime.now();
    final effectiveMethod = _getSavedMethod();

    // 1. محاولة جلب المواقيت (التجربة محلياً أو عبر API تتم داخل الـ UseCase/Repo)
    final result = await _getPrayerTimes(
      GetPrayerTimesParams(
        latitude: newLat,
        longitude: newLng,
        calculationMethod: effectiveMethod,
        year: now.year,
        month: now.month,
      ),
    );

    await result.fold(
      (failure) async {
        // فشل: Snackbar وتجاهل التغيير
        _errorController.add(AppStrings.homeLocationDownloadError(newCity));
      },
      (month) async {
        // نجاح: احفظ الموقع الجديد وحمّل البيانات
        await _locationCacheService.save(
          lat: newLat,
          lng: newLng,
          cityName: newCity,
          mode: 'gps',
        );

        try {
          final today = month.firstWhere(
            (t) => t.date.day == now.day && t.date.month == now.month,
          );

          await _cacheService.saveMonth(
            times: month.map((e) => PrayerTimesModel.fromEntity(e)).toList(),
            lat: newLat,
            lng: newLng,
            method: effectiveMethod,
            year: now.year,
            month: now.month,
          );

          final settings = _loadAllSettingsSync();
          _emitLoaded(today, month, newCity, settings);
          _notifService.scheduleAll(month: month, settings: settings);

          await _cacheService.clearExpiredData();
          _checkAndPrefetchNextMonth(newLat, newLng, newCity, effectiveMethod);
        } catch (e) {
          _errorController.add(AppStrings.homeUnexpectedError);
        }
      },
    );
  }

  Future<void> onManualCitySelected(String city, double lat, double lng) async {
    await _locationCacheService.save(
      lat: lat,
      lng: lng,
      cityName: city,
      mode: 'manual',
    );
    await loadPrayerTimes(
      lat: lat,
      lng: lng,
      cityName: city,
      calcMethod: _getSavedMethod(),
      forceRefresh: true,
    );
  }

  Future<void> switchToGpsMode() async {
    await _locationCacheService.clear();
    await _prefs.setInt(AppKeys.locationChoiceKey, 0);
    await initLocation();
  }

  int _getSavedMethod() => _prefs.getInt(AppKeys.calculationMethodKey) ?? 3;

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (state is PrayerLoaded) {
        final loadedState = state as PrayerLoaded;
        final info = loadedState.today.getDisplayInfo();
        displayInfoNotifier.value = info;
        _checkPrayerTransition(info);
      }
    });
  }

  void _checkPrayerTransition(PrayerDisplayInfo info) {
    if (_lastPrayer != info.prayer) {
      _lastPrayer = info.prayer;
      emit(state);
    }
  }

  Future<void> updateNotifSettings(PrayerNotifSettingsEntity settings) async {
    if (state is! PrayerLoaded) return;
    final loaded = state as PrayerLoaded;

    await _getPrayerTimes.repository.saveNotifSettings(settings);

    final updatedSettings = Map<PrayerName, PrayerNotifSettingsEntity>.from(
      loaded.notifSettings,
    )..[settings.prayer] = settings;

    if (!isClosed) {
      emit(
        PrayerLoaded(
          today: loaded.today,
          month: loaded.month,
          cityName: loaded.cityName,
          notifSettings: updatedSettings,
          lastUpdate: DateTime.now(),
        ),
      );
    }

    _notifService.scheduleAll(month: loaded.month, settings: updatedSettings);
  }

  @override
  Future<void> close() {
    _locationChangedController.close();
    _errorController.close();
    _ticker?.cancel();
    displayInfoNotifier.dispose();
    return super.close();
  }
}

class LocationChangedEvent {
  final String oldCity;
  final String newCity;
  final double newLat, newLng;

  LocationChangedEvent({
    required this.oldCity,
    required this.newCity,
    required this.newLat,
    required this.newLng,
  });
}
