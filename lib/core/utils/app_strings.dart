// NOTE:
//
// All app strings must be added here only.
// Follow clear naming (camelCase) and group by feature/screen.
// Avoid duplicating strings anywhere else in the app.
// Keep text consistent, readable, and reusable.

import 'package:easy_localization/easy_localization.dart';

abstract class AppStrings {
  // Common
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

  // Onboarding
  static String get onboardingSkip => 'onboarding_skip'.tr();
  static String get onboardingNext => 'onboarding_next'.tr();
  static String get onboardingBack => 'onboarding_back'.tr();
  static String get onboardingDone => 'onboarding_done'.tr();

  // Onboarding Pages
  static String get splashTagline => 'splash_tagline'.tr();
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

  // Language Selection
  static String get ob4LanguageTitle => 'ob4_language_title'.tr();
  static String get arabic => 'arabic'.tr();
  static String get english => 'english'.tr();

  // Home Screen
  static String get home => 'home'.tr();
  static String get welcomeMessage => 'welcomeMessage'.tr();
  static String get logout => 'logout'.tr();
  static String get logoutSuccess => 'logoutSuccess'.tr();
  static String get signInAborted => 'signInAborted'.tr();
}
