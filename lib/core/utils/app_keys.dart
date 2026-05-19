// NOTE:
//
// Add all keys here as static const.
// Use clear, consistent naming (camelCase + descriptive).
// Avoid hardcoding keys anywhere else in the app.

abstract class AppKeys {
  // General & Auth
  static const String tokenKey = 'token';
  static const String isLoggedInKey = 'isLoggedIn';
  static const String userDataKey = 'userData';
  static const String themeModeKey = 'theme_mode';
  static const String languageKey = 'app_locale';
  static const String onboardingKey = 'onboarding';

  // Location (shared between Onboarding & Home)
  static const String locationChoiceKey =
      'location_choice'; // 0 = GPS, 1 = Manual
  static const String latitudeKey = 'manual_latitude';
  static const String longitudeKey = 'manual_longitude';
  static const String cityNameKey = 'manual_city_name';
  static const String locationTimestampKey = 'location_timestamp';
  static const double manualLocationAlertDistanceKm = 50.0;

  // Prayer Cache
  static const String prayerCacheMetaKey = 'prayer_cache_meta';
  static const String prayerCacheDataKey = 'prayer_cache_data';

  // Settings & Notifications
  static const String calculationMethodKey = 'calculation_method';
  static const String notifSettingsPrefixKey = 'notif_settings_';

  // Default Notification Settings (from Onboarding)
  static const String notifAdhanKey = 'notif_adhan';
  static const String notifPreAdhanKey = 'notif_pre_adhan';
  static const String notifIqamaKey = 'notif_iqama';
}
