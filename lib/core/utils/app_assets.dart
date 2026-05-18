// ---------------------------------------------------------------------------
// TEAM INSTRUCTIONS - HOW TO ADD NEW ASSETS:
// 1. Add the asset to 'assets/icons/'.
// 2. Add the asset name to the appropriate class below.
// 3. Use lowerCamelCase for variable names.
// 4. Always use the path constants (_iconsPath).
// ---------------------------------------------------------------------------

import 'package:flutter/material.dart';

abstract class AppIcons {
  static const String _iconsPath = 'assets/icons/';

  // Example: static const String yourIcon = '${_iconsPath}icon_name.svg';

  static const String googleIcon = '${_iconsPath}google_icon.svg';
  static const String homeIcon = '${_iconsPath}home_icon.svg';
  static const String quranIcon = '${_iconsPath}quran_icon.svg';
  static const String adhkarIcon = '${_iconsPath}adhkar_icon.svg';

  // static const String hadithIcon = '${_iconsPath}hadith_icon.svg';
  // static const String profileIcon = '${_iconsPath}profile_icon.svg';

  // temp icons until use real icons
  static const hadithIcon = Icons.auto_stories_rounded;
  static const profileIcon = Icons.person_outline_rounded;

  // Prayer Icons (Temp)
  static const fajrIcon = Icons.brightness_low_rounded;
  static const sunriseIcon = Icons.wb_sunny_outlined;
  static const dhuhrIcon = Icons.wb_sunny_rounded;
  static const asrIcon = Icons.cloud_queue_rounded;
  static const maghribIcon = Icons.brightness_4_rounded;
  static const ishaIcon = Icons.nightlight_round;
}

abstract class AppImages {
  static const String _imagesPath = 'assets/images/';

  // Example: static const String yourIcon = '${_imagesPath}image_name.svg';

  // static const String appImage = '${_imagesPath}sakeena_logo.svg';
  static const String appImage = '${_imagesPath}sakeena_logo.png';
}
