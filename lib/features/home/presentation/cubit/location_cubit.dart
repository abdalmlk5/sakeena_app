import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:sakeena_app/core/error/failure.dart';
import 'package:sakeena_app/core/services/location_cache_service.dart';
import 'package:sakeena_app/core/utils/app_keys.dart';
import 'package:sakeena_app/features/home/domain/usecases/get_location_usecase.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'location_state.dart';

@injectable
class LocationCubit extends Cubit<LocationState> {
  final GetLocationUseCase _getLocationUseCase;
  final SharedPreferences _prefs;
  final LocationCacheService _locationCacheService;

  LocationCubit(
    this._getLocationUseCase,
    this._prefs,
    this._locationCacheService,
  ) : super(_computeInitialState(_locationCacheService, _prefs));

  static LocationState _computeInitialState(
    LocationCacheService cacheService,
    SharedPreferences prefs,
  ) {
    final cached = cacheService.getSaved();
    if (cached == null) return LocationInitial();

    final choice = prefs.getInt(AppKeys.locationChoiceKey) ?? 0;

    if (choice == 1) {
      // Manual Mode
      return LocationLoaded(
        latitude: cached.lat,
        longitude: cached.lng,
        cityName: cached.cityName,
      );
    }

    // GPS Mode: Check if cached GPS location is fresh
    if (cached.mode == 'gps' && cacheService.isGPSLocationFresh()) {
      return LocationLoaded(
        latitude: cached.lat,
        longitude: cached.lng,
        cityName: cached.cityName,
      );
    }

    return LocationInitial();
  }

  Future<void> initLocation() async {
    // If already loaded from cache (Synchronous), we might still want to refresh GPS
    // but without showing a loading screen if we have valid cache.
    if (state is LocationLoaded) {
      final choice = _prefs.getInt(AppKeys.locationChoiceKey) ?? 0;
      if (choice == 0 && !_locationCacheService.isGPSLocationFresh()) {
        // Refresh GPS in background if it's not fresh enough
        await getCurrentLocation(silent: true);
      }
      return;
    }

    final choice = _prefs.getInt(AppKeys.locationChoiceKey) ?? 0;
    if (choice == 1) {
      // Manual mode but no cache (shouldn't happen if onboarding is done)
      emit(LocationInitial());
      return;
    }

    // GPS mode and no fresh cache
    await getCurrentLocation();
  }

  Future<void> getCurrentLocation({bool silent = false}) async {
    if (!silent) emit(LocationLoading());

    final result = await _getLocationUseCase();
    result.fold(
      (failure) {
        if (!silent) {
          emit(
            LocationError(
              message: failure.message,
              isPermissionDenied: failure is PermissionFailure,
            ),
          );
        }
      },
      (location) {
        emit(
          LocationLoaded(
            latitude: location.latitude,
            longitude: location.longitude,
            cityName: location.cityName,
          ),
        );
      },
    );
  }

  Future<void> setManualLocation({
    required String cityName,
    required double lat,
    required double lng,
  }) async {
    emit(LocationLoading());
    await _prefs.setInt(AppKeys.locationChoiceKey, 1);
    await _prefs.setString(AppKeys.cityNameKey, cityName);
    await _prefs.setDouble(AppKeys.latitudeKey, lat);
    await _prefs.setDouble(AppKeys.longitudeKey, lng);

    emit(LocationLoaded(latitude: lat, longitude: lng, cityName: cityName));
  }

  Future<void> setGpsLocation() async {
    await _prefs.setInt(AppKeys.locationChoiceKey, 0);
    await getCurrentLocation();
  }
}
