import 'package:injectable/injectable.dart';
import 'package:sakeena_app/core/utils/app_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

@singleton
class LocationCacheService {
  final SharedPreferences _prefs;

  static const int _gpsMaxAgeHours = 6;

  LocationCacheService(this._prefs);

  Future<void> save({
    required double lat,
    required double lng,
    required String cityName,
    required String mode, // 'gps' أو 'manual'
  }) async {
    final modeInt = mode == 'manual' ? 1 : 0;
    await _prefs.setInt(AppKeys.locationChoiceKey, modeInt);
    await _prefs.setDouble(AppKeys.latitudeKey, lat);
    await _prefs.setDouble(AppKeys.longitudeKey, lng);
    await _prefs.setString(AppKeys.cityNameKey, cityName);
    await _prefs.setInt(
      AppKeys.locationTimestampKey,
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  CachedLocation? getSaved() {
    final choice = _prefs.getInt(AppKeys.locationChoiceKey) ?? 0;
    final lat = _prefs.getDouble(AppKeys.latitudeKey);
    final lng = _prefs.getDouble(AppKeys.longitudeKey);
    final city = _prefs.getString(AppKeys.cityNameKey);

    if (lat == null || lng == null || city == null) return null;

    return CachedLocation(
      lat: lat,
      lng: lng,
      cityName: city,
      mode: choice == 1 ? 'manual' : 'gps',
    );
  }

  bool isGPSLocationFresh() {
    final choice = _prefs.getInt(AppKeys.locationChoiceKey) ?? 0;
    if (choice == 1) return true; // manual mode is always fresh

    final timestamp = _prefs.getInt(AppKeys.locationTimestampKey);
    if (timestamp == null) return false;
    final age = DateTime.now().difference(
      DateTime.fromMillisecondsSinceEpoch(timestamp),
    );
    return age.inHours < _gpsMaxAgeHours;
  }

  bool isManualModeWithoutCity() {
    final choice = _prefs.getInt(AppKeys.locationChoiceKey) ?? 0;
    final city = _prefs.getString(AppKeys.cityNameKey);
    return choice == 1 && (city == null || city.isEmpty);
  }

  Future<void> clear() async {
    await _prefs.remove(AppKeys.locationChoiceKey);
    await _prefs.remove(AppKeys.latitudeKey);
    await _prefs.remove(AppKeys.longitudeKey);
    await _prefs.remove(AppKeys.cityNameKey);
    await _prefs.remove(AppKeys.locationTimestampKey);
  }
}

class CachedLocation {
  final double lat, lng;
  final String cityName, mode;

  CachedLocation({
    required this.lat,
    required this.lng,
    required this.cityName,
    required this.mode,
  });
}
