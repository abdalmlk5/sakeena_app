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
  // static const String homeIcon = '${_iconsPath}home_icon.svg';
  // static const String quranIcon = '${_iconsPath}quran_icon.svg';
  // static const String hadithIcon = '${_iconsPath}hadith_icon.svg';
  // static const String adhkarIcon = '${_iconsPath}adhkar_icon.svg';
  // static const String profileIcon = '${_iconsPath}profile_icon.svg';

  // temp icons untile use real icons
  static const homeIcon = Icons.home_rounded;
  static const quranIcon = Icons.menu_book;
  static const hadithIcon = Icons.auto_stories_rounded;
  static const adhkarIcon = Icons.waves_rounded;
  static const profileIcon = Icons.person_outline_rounded;
}

abstract class AppImages {
  static const String _imagesPath = 'assets/images/';

  // Example: static const String yourIcon = '${_imagesPath}image_name.svg';

  // static const String appImage = '${_imagesPath}sakeena_logo.svg';
  static const String appImage = '${_imagesPath}sakeena_logo.png';
}
