// NOTE:
//
// All app strings must be added here only.
// Follow clear naming (camelCase) and group by feature/screen.
// Avoid duplicating strings anywhere else in the app.
// Keep text consistent, readable, and reusable.

import 'package:easy_localization/easy_localization.dart';

abstract class AppStrings {
  // Common
  static String get hello => 'hello'.tr();
  static String get welcome => 'welcome'.tr();
  static String get success => 'success'.tr();
  static String get fieldRequired => 'fieldRequired'.tr();

  // Auth - General
  static String get email => 'email'.tr();
  static String get password => 'password'.tr();
  static String get login => 'login'.tr();
  static String get register => 'register'.tr();
  static String get fullName => 'fullName'.tr();

  // Login Screen
  static String get welcomeBack => 'welcomeBack'.tr();
  static String get loginSubtitle => 'loginSubtitle'.tr();
  static String get forgotPassword => 'forgotPassword'.tr();
  static String get resetPassword => 'resetPassword'.tr();
  static String get forgotPasswordSubtitle => 'forgotPasswordSubtitle'.tr();
  static String get passwordResetEmailSent => 'passwordResetEmailSent'.tr();
  static String get loginWithGoogle => 'loginWithGoogle'.tr();
  static String get or => 'or'.tr();
  static String get dontHaveAccount => 'dontHaveAccount'.tr();
  static String get signupNow => 'signupNow'.tr();

  // App-wide
  static String get appName => 'appName'.tr();
  static String get appNameArabic => 'appNameArabic'.tr();
  static String get appNameEnglish => 'appNameEnglish'.tr();
  static String get emailHint => 'emailHint'.tr();
  static String get passwordHint => 'passwordHint'.tr();
  static String get userFallback => 'userFallback'.tr();
  static String get nameHint => 'nameHint'.tr();

  // Success messages
  static String get loginSuccess => 'loginSuccess'.tr();
  static String get registerSuccess => 'registerSuccess'.tr();

  // Register Screen
  static String get createAccount => 'createAccount'.tr();
  static String get registerSubtitle => 'registerSubtitle'.tr();
  static String get alreadyHaveAccount => 'alreadyHaveAccount'.tr();

  // Error messages
  static String get someThingWentWrong => 'someThingWentWrong'.tr();
  static String get connectionTimeout => 'connectionTimeout'.tr();
  static String get sendTimeout => 'sendTimeout'.tr();
  static String get receiveTimeout => 'receiveTimeout'.tr();
  static String get requestCancelled => 'requestCancelled'.tr();
  static String get noInternetConnection => 'noInternetConnection'.tr();
  static String get unexpectedError => 'unexpectedError'.tr();
  static String get unknownError => 'unknownError'.tr();
  static String get invalidRequest => 'invalidRequest'.tr();
  static String get authFailed => 'authFailed'.tr();
  static String get forbidden => 'forbidden'.tr();
  static String get notFound => 'notFound'.tr();
  static String get serverError => 'serverError'.tr();
  static String get defaultError => 'defaultError'.tr();
  static String get defaultErrorTryAgain => 'defaultErrorTryAgain'.tr();
  static String get unexpectedErrorTryAgain => 'unexpectedErrorTryAgain'.tr();
  static String get userAlreadyExists => 'userAlreadyExists'.tr();
  static String get invalidGender => 'invalidGender'.tr();
  static String get invalidPhoneFormat => 'invalidPhoneFormat'.tr();
  static String get userNotFound => 'userNotFound'.tr();
  static String get wrongPassword => 'wrongPassword'.tr();
  static String get emailAlreadyInUse => 'emailAlreadyInUse'.tr();
  static String get weakPassword => 'weakPassword'.tr();

  // Validation messages
  static String get emailRequired => 'emailRequired'.tr();
  static String get invalidEmail => 'invalidEmail'.tr();
  static String get passwordRequired => 'passwordRequired'.tr();
  static String get passwordTooShort => 'passwordTooShort'.tr();
  static String get passwordLowercase => 'passwordLowercase'.tr();
  static String get passwordUppercase => 'passwordUppercase'.tr();
  static String get passwordNumber => 'passwordNumber'.tr();
  static String get passwordNotMatched => 'passwordNotMatched'.tr();
  static String get confirmPasswordRequired => 'confirmPasswordRequired'.tr();
  static String get usernameRequired => 'usernameRequired'.tr();
  static String get usernameTooShort => 'usernameTooShort'.tr();
  static String get usernameInvalid => 'usernameInvalid'.tr();
  static String get firstNameRequired => 'firstNameRequired'.tr();
  static String get lastNameRequired => 'lastNameRequired'.tr();
  static String get nameTooShort => 'nameTooShort'.tr();
  static String get nameNoNumbers => 'nameNoNumbers'.tr();
  static String get phoneRequired => 'phoneRequired'.tr();

  // Onboarding & Splash
  static String get splashTagline => 'splash_tagline'.tr();
  static String get onboardingSkip => 'onboarding_skip'.tr();
  static String get onboardingNext => 'onboarding_next'.tr();
  static String get onboardingBack => 'onboarding_back'.tr();
  static String get onboardingDone => 'onboarding_done'.tr();
  static String get ob1Title => 'ob1_title'.tr();
  static String get ob1Subtitle => 'ob1_subtitle'.tr();
  static String get ob2Title => 'ob2_title'.tr();
  static String get ob2Subtitle => 'ob2_subtitle'.tr();
  static String get ob2OptionGps => 'ob2_option_gps'.tr();
  static String get ob2OptionManual => 'ob2_option_manual'.tr();
  static String get ob3Title => 'ob3_title'.tr();
  static String get ob3Subtitle => 'ob3_subtitle'.tr();
  static String get ob3NotifAdhan => 'ob3_notif_adhan'.tr();
  static String get ob3NotifPre => 'ob3_notif_pre'.tr();
  static String get ob3NotifIqama => 'ob3_notif_iqama'.tr();
  static String get ob3Note => 'ob3_note'.tr();
  static String get ob4Title => 'ob4_title'.tr();
  static String get ob4Subtitle => 'ob4_subtitle'.tr();
  static String get ob4Dark => 'ob4_dark'.tr();
  static String get ob4Light => 'ob4_light'.tr();
  static String get ob4System => 'ob4_system'.tr();
  static String get ob4LanguageTitle => 'ob4_language_title'.tr();
  static String get arabic => 'arabic'.tr();
  static String get english => 'english'.tr();

  // Main Navigation & Tabs
  static String get quran => 'quran'.tr();
  static String get hadith => 'hadith'.tr();
  static String get adhkar => 'adhkar'.tr();
  static String get profile => 'profile'.tr();
  static String get comingSoon => 'comingSoon'.tr();
  static String get homeSubtitle => 'homeSubtitle'.tr();
  static String get quranSubtitle => 'quranSubtitle'.tr();
  static String get hadithSubtitle => 'hadithSubtitle'.tr();
  static String get adhkarSubtitle => 'adhkarSubtitle'.tr();
  static String get profileSubtitle => 'profileSubtitle'.tr();
  static String get home => 'home'.tr();
  static String get welcomeMessage => 'welcomeMessage'.tr();
  static String get logout => 'logout'.tr();
  static String get logoutSuccess => 'logoutSuccess'.tr();
  static String get signInAborted => 'signInAborted'.tr();

  // Home Feature - Prayer Times
  static String get homeNextPrayer => 'home_next_prayer'.tr();
  static String get homeCurrentPrayer => 'home_current_prayer'.tr();
  static String get homeFajr => 'home_fajr'.tr();
  static String get homeSunrise => 'home_sunrise'.tr();
  static String get homeDhuhr => 'home_dhuhr'.tr();
  static String get homeAsr => 'home_asr'.tr();
  static String get homeMaghrib => 'home_maghrib'.tr();
  static String get homeIsha => 'home_isha'.tr();
  static String get homeChangeCity => 'home_change_city'.tr();
  static String get homeSave => 'home_save'.tr();
  static String get homeLoading => 'home_loading'.tr();
  static String get homeRetry => 'home_retry'.tr();
  static String get homeLocationError => 'home_location_error'.tr();
  static String get homePermissionDenied => 'home_permission_denied'.tr();
  static String get homeNextLabel => 'home_next_label'.tr();
  static String get homeCurrentLabel => 'home_current_label'.tr();
  static String get homePrayerSettings => 'home_prayer_settings'.tr();
  static String get quranTitle => 'quran_title'.tr();
  static String get qiblaTitle => 'qibla_title'.tr();
  static String get qiblaNoSensor => 'qibla_no_sensor'.tr();
  static String get qiblaDirectionLabel => 'qibla_direction_label'.tr();
  static String get adhkarTitle => 'adhkar_title'.tr();
  static String get adhkarMorning => 'adhkar_morning'.tr();
  static String get adhkarEvening => 'adhkar_evening'.tr();
  static String get adhkarSleep => 'adhkar_sleep'.tr();
  static String get adhkarWakeUp => 'adhkar_wake_up'.tr();
  static String get adhkarPrayer => 'adhkar_prayer'.tr();
  static String get adhkarMosque => 'adhkar_mosque'.tr();
  static String get homeSearchCity => 'home_search_city'.tr();
  static String get homeUseGps => 'home_use_gps'.tr();
  static String get homeOrSearch => 'home_or_search'.tr();
  static String get homeSearching => 'home_searching'.tr();
  static String get homeNoResults => 'home_no_results'.tr();
  static String get homeSelectLocation => 'home_select_location'.tr();
  static String get homeGpsSubtitle => 'home_gps_subtitle'.tr();
  static String get homeExpandHint => 'home_expand_hint'.tr();
  static String get homeTimeRemaining => 'home_time_remaining'.tr();
  static String get homeTimePassed => 'home_time_passed'.tr();
  static String get homeSunriseWindow => 'home_sunrise_window'.tr();

  // Home Feature - Notifications
  static String get homeAdhanNotif => 'home_adhan_notif'.tr();
  static String get homePreAdhanNotif => 'home_pre_adhan_notif'.tr();
  static String get homeIqamaNotif => 'home_iqama_notif'.tr();
  static String get homePreAdhanMin => 'home_pre_adhan_min'.tr();
  static String get homeIqamaMin => 'home_iqama_min'.tr();

  // Calculation Methods
  static String get homeCalcMethod => 'home_calc_method'.tr();
  static String get homeCalcEgyptian => 'home_calc_egyptian'.tr();
  static String get homeCalcMwl => 'home_calc_mwl'.tr();
  static String get homeCalcKarachi => 'home_calc_karachi'.tr();
  static String get homeCalcNorthAmerica => 'home_calc_northamerica'.tr();
  static String get homeCalcUmmAlQura => 'home_calc_ummAlQura'.tr();
  static String get homeCalcDubai => 'home_calc_dubai'.tr();
  static String get homeCalcKuwait => 'home_calc_kuwait'.tr();
  static String get homeCalcQatar => 'home_calc_qatar'.tr();
  static String get homeCalcSingapore => 'home_calc_singapore'.tr();
  static String get homeCalcTehran => 'home_calc_tehran'.tr();
  static String get homeCalcTurkey => 'home_calc_turkey'.tr();

  // Time Units & Countdown
  static String get homeHours => 'home_hours'.tr();
  static String get homeMinutes => 'home_minutes'.tr();
  static String get homeSeconds => 'home_seconds'.tr();

  // Cache & Location Errors
  static String get cacheExpiredTitle => 'cache_expired_title'.tr();
  static String get cacheExpiredBody => 'cache_expired_body'.tr();
  static String get cacheRetry => 'cache_retry'.tr();
  static String get cacheLastUpdate => 'cache_last_update'.tr();
  static String get manualLocationTitle => 'manual_location_title'.tr();
  static String get manualLocationBody => 'manual_location_body'.tr();
  static String get manualLocationBtn => 'manual_location_btn'.tr();
  static String get pullRefreshHint => 'pull_refresh_hint'.tr();
  static String get locationUpdated => 'location_updated'.tr();
  static String get prefetchDone => 'prefetch_done'.tr();

  // Location Change Dialog
  static String get homeLocationDetectedTitle =>
      'home_location_detected_title'.tr();
  static String get homeLocationDetectedMsg1 =>
      'home_location_detected_msg1'.tr();
  static String get homeLocationDetectedMsg2 =>
      'home_location_detected_msg2'.tr();
  static String get homeLocationDetectedMsg3 =>
      'home_location_detected_msg3'.tr();
  static String homeLocationDownloadBtn(String city) =>
      'home_location_download_btn'.tr(args: [city]);
  static String homeLocationKeepBtn(String city) =>
      'home_location_keep_btn'.tr(args: [city]);
  static String homeLocationDownloadError(String city) =>
      'home_location_download_error'.tr(args: [city]);
  static String get homeUnexpectedError => 'home_unexpected_error'.tr();

  // Compatibility Shorthands
  static String get hourAbbr => 'home_hours'.tr();
  static String get minuteAbbr => 'home_minutes'.tr();
}
