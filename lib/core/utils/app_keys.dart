// NOTE:
//
// Add all keys here as static const.
// Use clear, consistent naming (camelCase + descriptive).
// Avoid hardcoding keys anywhere else in the app.

abstract class AppKeys {
  static const String tokenKey = 'token';
  static const String isLoggedInKey = 'isLoggedIn';
  static const String userDataKey = 'userData';
  static const String themeModeKey = 'theme_mode';
  static const String onboardingKey = 'onboarding';

  // Onboarding Preferences
  static const String locationChoiceKey = 'location_choice';
  static const String notifAdhanKey = 'notif_adhan';
  static const String notifPreAdhanKey = 'notif_pre_adhan';
  static const String notifIqamaKey = 'notif_iqama';
}
