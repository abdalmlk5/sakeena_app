import 'dart:convert';

import 'package:adhan/adhan.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/services/prayer_cache_service.dart';
import '../../../../core/utils/app_keys.dart';
import '../../domain/entities/prayer_times_entity.dart';
import '../models/prayer_notif_settings_model.dart';
import '../models/prayer_times_model.dart';

abstract interface class PrayerTimesLocalDataSource {
  Future<List<PrayerTimesModel>> calculateMonth({
    required double lat,
    required double lng,
    required int method,
    required int year,
    required int month,
  });
  Future<List<PrayerTimesModel>?> getCachedPrayerTimes();
  Future<void> cachePrayerTimes(
    List<PrayerTimesModel> times,
    int year,
    int month,
  );
  Future<bool> isCacheValid(
    double lat,
    double lng,
    int method,
    int year,
    int month,
  );
  Future<PrayerNotifSettingsModel> getNotifSettings(String prayerName);
  Future<void> saveNotifSettings(PrayerNotifSettingsModel model);
  int getCalculationMethod();
  Future<void> saveCalculationMethod(int method);
}

@Injectable(as: PrayerTimesLocalDataSource)
class PrayerTimesLocalDataSourceImpl implements PrayerTimesLocalDataSource {
  final SharedPreferences _prefs;
  final PrayerCacheService _cacheService;

  PrayerTimesLocalDataSourceImpl(this._prefs, this._cacheService);

  @override
  Future<List<PrayerTimesModel>> calculateMonth({
    required double lat,
    required double lng,
    required int method,
    required int year,
    required int month,
  }) async {
    List<PrayerTimesModel> result = [];
    final coordinates = Coordinates(lat, lng);
    final params = _getParams(method);
    final daysInMonth = DateTime(year, month + 1, 0).day;

    for (int day = 1; day <= daysInMonth; day++) {
      final dc = DateComponents(year, month, day);
      final pt = PrayerTimes(coordinates, dc, params);
      final hijri = _calculateHijri(year, month, day);

      result.add(
        PrayerTimesModel(
          fajr: pt.fajr,
          sunrise: pt.sunrise,
          dhuhr: pt.dhuhr,
          asr: pt.asr,
          maghrib: pt.maghrib,
          isha: pt.isha,
          date: DateTime(year, month, day),
          hijriDate: _formatAr(hijri),
          hijriDateEn: _formatEn(hijri),
          latitude: lat,
          longitude: lng,
          cityName: '',
          calculationMethod: method,
        ),
      );
    }
    return result;
  }

  CalculationParameters _getParams(int method) {
    switch (method) {
      case 0:
        return CalculationMethod.egyptian.getParameters();
      case 1:
        return CalculationMethod.muslim_world_league.getParameters();
      case 2:
        return CalculationMethod.karachi.getParameters();
      case 3:
        return CalculationMethod.north_america.getParameters();
      case 4:
        return CalculationMethod.umm_al_qura.getParameters();
      case 5:
        return CalculationMethod.dubai.getParameters();
      case 6:
        return CalculationMethod.kuwait.getParameters();
      case 7:
        return CalculationMethod.qatar.getParameters();
      case 8:
        return CalculationMethod.singapore.getParameters();
      case 9:
        return CalculationMethod.tehran.getParameters();
      case 10:
        return CalculationMethod.turkey.getParameters();
      default:
        return CalculationMethod.egyptian.getParameters();
    }
  }

  @override
  Future<bool> isCacheValid(
    double lat,
    double lng,
    int method,
    int year,
    int month,
  ) async {
    return _cacheService.isCacheValid(lat: lat, lng: lng, method: method);
  }

  @override
  Future<List<PrayerTimesModel>?> getCachedPrayerTimes() async {
    return _cacheService.getMonthFromCache();
  }

  @override
  Future<void> cachePrayerTimes(
    List<PrayerTimesModel> times,
    int year,
    int month,
  ) async {
    await _cacheService.saveMonth(
      times: times,
      lat: times.first.latitude,
      lng: times.first.longitude,
      method: times.first.calculationMethod,
      year: year,
      month: month,
    );
  }

  @override
  Future<PrayerNotifSettingsModel> getNotifSettings(String prayerName) async {
    final String? jsonStr = _prefs.getString(
      '${AppKeys.notifSettingsPrefixKey}$prayerName',
    );
    if (jsonStr != null) {
      return PrayerNotifSettingsModel.fromJson(jsonDecode(jsonStr));
    }

    // Default from onboarding using AppKeys
    final adhanDefault = _prefs.getBool(AppKeys.notifAdhanKey) ?? true;
    final preAdhanDefault = _prefs.getBool(AppKeys.notifPreAdhanKey) ?? false;
    final iqamaDefault = _prefs.getBool(AppKeys.notifIqamaKey) ?? false;

    final prayerEnum = PrayerName.values.firstWhere(
      (p) => p.name == prayerName,
    );

    return PrayerNotifSettingsModel(
      prayer: prayerEnum,
      adhanEnabled: adhanDefault,
      preAdhanEnabled: preAdhanDefault,
      preAdhanMinutes:
          10, // Not explicitly in onboarding state but defaulted in model
      iqamaEnabled: iqamaDefault,
      iqamaMinutes:
          15, // Not explicitly in onboarding state but defaulted in model
    );
  }

  @override
  Future<void> saveNotifSettings(PrayerNotifSettingsModel model) async {
    final String jsonStr = jsonEncode(model.toJson());
    await _prefs.setString(
      '${AppKeys.notifSettingsPrefixKey}${model.prayer.name}',
      jsonStr,
    );
  }

  @override
  int getCalculationMethod() {
    return _prefs.getInt(AppKeys.calculationMethodKey) ?? 3;
  }

  @override
  Future<void> saveCalculationMethod(int method) async {
    await _prefs.setInt(AppKeys.calculationMethodKey, method);
  }

  Map<String, int> _calculateHijri(int y, int m, int d) {
    int a = (14 - m) ~/ 12;
    int yr = y + 4800 - a;
    int mo = m + 12 * a - 3;
    int jd =
        d +
        (153 * mo + 2) ~/ 5 +
        365 * yr +
        yr ~/ 4 -
        yr ~/ 100 +
        yr ~/ 400 -
        32045;
    int l = jd - 1948440 + 10632;
    int n = (l - 1) ~/ 10631;
    l = l - 10631 * n + 354;
    int j =
        ((10985 - l) ~/ 5316) * ((50 * l) ~/ 17719) +
        (l ~/ 5670) * ((43 * l) ~/ 15238);
    l =
        l -
        ((30 - j) ~/ 15) * ((17719 * j) ~/ 50) -
        (j ~/ 16) * ((15238 * j) ~/ 43) +
        29;
    int hm = (24 * l) ~/ 709;
    int hd = l - (709 * hm) ~/ 24;
    int hy = 30 * n + j - 30;
    return {'year': hy, 'month': hm, 'day': hd};
  }

  static const _arMonths = [
    'محرم',
    'صفر',
    'ربيع الأول',
    'ربيع الآخر',
    'جمادى الأولى',
    'جمادى الآخرة',
    'رجب',
    'شعبان',
    'رمضان',
    'شوال',
    'ذو القعدة',
    'ذو الحجة',
  ];

  static const _enMonths = [
    'Muharram',
    'Safar',
    'Rabi Al-Awwal',
    'Rabi Al-Akhir',
    'Jumada Al-Awwal',
    'Jumada Al-Akhira',
    'Rajab',
    "Sha'ban",
    'Ramadan',
    'Shawwal',
    "Dhul Qa'dah",
    'Dhul Hijjah',
  ];

  String _toAr(int n) {
    const d = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    return n.toString().split('').map((c) => d[int.parse(c)]).join();
  }

  String _formatAr(Map h) =>
      '${_toAr(h['day']!)} ${_arMonths[h['month']! - 1]} ${_toAr(h['year']!)}';
  String _formatEn(Map h) =>
      '${h['day']} ${_enMonths[h['month']! - 1]} ${h['year']}';
}
