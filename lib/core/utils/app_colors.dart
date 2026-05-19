import 'package:flutter/material.dart';

import '../theme/theme_cubit.dart';

abstract class AppDarkColors {
  // ─── Background & Surface ───
  static const Color background = Color(0xFF0B1C2E); // deep navy
  static const Color surface = Color(0xFF0F2236); // slightly lighter
  static const Color surfaceContainer = Color(0xFF162A3D); // elevated cards
  static const Color surfaceLayer = Color(0xFF1A2F44); // hover / secondary

  // ─── Text Colors ───
  static const Color onSurface = Color(0xFFEAEAEA); // textPrimary
  static const Color onSurfaceVariant = Color(0xFFB8C4D2); // textSecondary
  static const Color onSurfaceVariantDim = Color(0xFF7D8A99); // textMuted
  static const Color disabled = Color(0xFF4C5A6A); // textDisabled

  // ─── Primary (Gold Accent) ───
  static const Color goldAccent = Color(0xFFC9A84C); // primaryGold
  static const Color goldAccentSoft = Color(0xFFE0C36A); // primaryGoldSoft
  static const Color goldAccentDark = Color(0xFF9E7B2F); // primaryGoldDark

  // ─── Spiritual / Specialty ───
  static const Color spiritualLight = Color(0xFFD9E4F0); // soft bluish white
  static const Color spiritualBlue = Color(0xFF6FA8DC); // calm highlight
  static const Color spiritualGlow = Color(0xFFAFC7E3); // subtle glow

  // ─── Status ───
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFE6C364);
  static const Color error = Color(0xFFFF6B6B);
  static const Color info = Color(0xFF4DA3FF);
  static const Color compassNorth = Color(0xFFFF5252);

  // ─── Sky & Celestial ───
  static const Color moon = Color(0xFFE8D5A3);
  static const Color sunInner = Color(0xFFFFF0A0);
  static const Color sunOuter = Color(0xFFFFD700);
  static const Color sunCore = Colors.white;
  static const Color skyStar = Colors.white;
  static const Color skyFajr1 = Color(0xFF0D1B2E);
  static const Color skyFajr2 = Color(0xFF1A1F3A);
  static const Color skyFajr3 = Color(0xFF4A3060);
  static const Color skyFajr4 = Color(0xFF8B5E83);
  static const Color skySunrise1 = Color(0xFF1A1F3A);
  static const Color skySunrise2 = Color(0xFF7B3F2F);
  static const Color skySunrise3 = Color(0xFFD4682A);
  static const Color skySunrise4 = Color(0xFFFFC87A);
  static const Color skyDhuhr1 = Color(0xFF1560A8);
  static const Color skyDhuhr2 = Color(0xFF2980D4);
  static const Color skyDhuhr3 = Color(0xFF5BA3E8);
  static const Color skyDhuhr4 = Color(0xFFADD8F7);
  static const Color skyAsr1 = Color(0xFF0D4A8A);
  static const Color skyAsr2 = Color(0xFF2970C0);
  static const Color skyAsr3 = Color(0xFF7BB8E8);
  static const Color skyAsr4 = Color(0xFFD4A843);
  static const Color skyMaghrib1 = Color(0xFF0B1020);
  static const Color skyMaghrib2 = Color(0xFF3D1A0A);
  static const Color skyMaghrib3 = Color(0xFFA04020);
  static const Color skyMaghrib4 = Color(0xFFFF8040);
  static const Color skyIsha1 = Color(0xFF050A15);
  static const Color skyIsha2 = Color(0xFF0A1428);
  static const Color skyIsha3 = Color(0xFF0F1E3C);
  static const Color skyIsha4 = Color(0xFF162444);

  // ─── Adhkar Colors ───
  static const Color adhkarMorning = Color(0xFF64B5F6);
  static const Color adhkarEvening = Color(0xFF7986CB);
  static const Color adhkarSleep = Color(0xFF9575CD);
  static const Color adhkarWakeup = Color(0xFFFFB74D);
  static const Color adhkarPrayer = Color(0xFF4DB6AC);
  static const Color adhkarMosque = Color(0xFF81C784);

  // ─── Sky Card Elements ───
  static const Color skyCardLabelBg = Color(0x73000000);
  static const Color skyCardTimerBg = Color(0x12FFFFFF);
  static const Color skyCardText = Colors.white;
  static const Color skyCardRingTrack = Color(0x1AFFFFFF);
  static const Color mosqueSilhouette = Color(0x9905111D);
  static const Color skyCardOverlay = Color(0x66000000);
  static const Color skyCardShadow = Color(0x4D000000); // Added for consistency

  // ─── Borders & Dividers ───
  static const Color outline = Color(0xFF2A3B4F); // border
  static const Color outlineVariant = Color(0xFF1F2E40); // borderSoft
  static const Color divider = Color(0xFF1B2A3A);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF0B1C2E), Color(0xFF162A3D)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

abstract class AppLightColors {
  static const Color background = Color(0xFFFDFBF7); // Pure, warmer cream
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceContainer = Color(0xFFFEF9F3);
  static const Color surfaceLayer = Color(0xFFF5F0E6);

  static const Color onSurface = Color(0xFF0B1C2E);
  static const Color onSurfaceVariant = Color(0xFF2A4A65);
  static const Color onSurfaceVariantDim = Color(0xFF6B8399);
  static const Color disabled = Color(0xFFA8BAC8);

  static const Color goldAccent = Color(0xFF8B6A2B); // Richer bronze-gold
  static const Color goldAccentSoft = Color(0xFFA38240);
  static const Color goldAccentDark = Color(0xFF6B511F);

  static const Color spiritualLight = Color(0xFF1A3A5C);
  static const Color spiritualBlue = Color(0xFF2D6DA3);
  static const Color spiritualGlow = Color(0xFF4A8FC4);

  static const Color success = Color(0xFF2A7A2E);
  static const Color warning = Color(0xFFB86A00);
  static const Color error = Color(0xFFC52828);
  static const Color info = Color(0xFF1558B8);
  static const Color compassNorth = Color(0xFFD32F2F);

  // ─── Sky & Celestial (Light Mode - Premium & Luxurious) ───
  static const Color moon = Color(0xFFF0E4B8);
  static const Color sunInner = Color(0xFFFFF9D6);
  static const Color sunOuter = Color(0xFFFFE082);
  static const Color sunCore = Colors.white;
  static const Color skyStar = Color(0x70FFFFFF);

  // Fajr: Elegant Cool Dawn (indigo → lavender → cream)
  static const Color skyFajr1 = Color(0xFF1E2B5E);
  static const Color skyFajr2 = Color(0xFF4A3F7A);
  static const Color skyFajr3 = Color(0xFF8B7BAA);
  static const Color skyFajr4 = Color(0xFFF0EAF8);

  // Sunrise: Warm Peach to Vibrant Orange (deep amber → gold → warm cream)
  static const Color skySunrise1 = Color(0xFF7A2E10);
  static const Color skySunrise2 = Color(0xFFBF5520);
  static const Color skySunrise3 = Color(0xFFE89040);
  static const Color skySunrise4 = Color(0xFFFFF4E0);

  // Dhuhr: Crystal Azure to Deep Blue (deep azure → sky blue → light cream)
  static const Color skyDhuhr1 = Color(0xFF0D4A7A);
  static const Color skyDhuhr2 = Color(0xFF1E78B0);
  static const Color skyDhuhr3 = Color(0xFF60B0D8);
  static const Color skyDhuhr4 = Color(0xFFE8F5FC);

  // Asr: Golden Honey to Rich Bronze (rich amber → golden → cream)
  static const Color skyAsr1 = Color(0xFF6A3A08);
  static const Color skyAsr2 = Color(0xFFB06018);
  static const Color skyAsr3 = Color(0xFFE8A030);
  static const Color skyAsr4 = Color(0xFFFFF8E8);

  // Maghrib: Sunset Gold to Royal Indigo (deep crimson → coral → peach cream)
  static const Color skyMaghrib1 = Color(0xFF4A1030);
  static const Color skyMaghrib2 = Color(0xFF902840);
  static const Color skyMaghrib3 = Color(0xFFCC6040);
  static const Color skyMaghrib4 = Color(0xFFFFE8D8);

  // Isha: Indigo to Deep Midnight Navy (midnight navy → medium navy → pale blue)
  static const Color skyIsha1 = Color(0xFF0A1228);
  static const Color skyIsha2 = Color(0xFF1A2848);
  static const Color skyIsha3 = Color(0xFF3A5070);
  static const Color skyIsha4 = Color(0xFFCDD8E5);

  // ─── Adhkar Colors ───
  static const Color adhkarMorning = Color(0xFF1976D2);
  static const Color adhkarEvening = Color(0xFF3F51B5);
  static const Color adhkarSleep = Color(0xFF673AB7);
  static const Color adhkarWakeup = Color(0xFFE65100);
  static const Color adhkarPrayer = Color(0xFF00897B);
  static const Color adhkarMosque = Color(0xFF2E7D32);

  // ─── Sky Card Elements (Light Mode - Premium Polish) ───
  static const Color skyCardLabelBg = Color(0x22000000);
  static const Color skyCardTimerBg = Color(0x15000000);
  static const Color skyCardText = Color(0xFFFAFAFA);
  static const Color skyCardRingTrack = Color(0x250B1C2E);
  static const Color mosqueSilhouette = Color(0x55000000);
  static const Color skyCardOverlay = Color(0xFFFFFFFF);
  static const Color skyCardShadow = Color(0x1F0B1C2E); // Added for consistency

  static const Color outline = Color(0xFFDED4C0);
  static const Color outlineVariant = Color(0xFFEEE6D8);
  static const Color divider = Color(0xFFF1EAE0);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFFDFBF7), Color(0xFFF5F0E6)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

/// Centralized color manager that switches between themes dynamically.
abstract class AppColors {
  /// Returns the current brightness state from [ThemeCubit].
  static bool get isDark => ThemeCubit.I.isDark;

  static Color _pick(Color dark, Color light) => isDark ? dark : light;

  static Color get background =>
      _pick(AppDarkColors.background, AppLightColors.background);
  static Color get surface =>
      _pick(AppDarkColors.surface, AppLightColors.surface);
  static Color get surfaceContainer =>
      _pick(AppDarkColors.surfaceContainer, AppLightColors.surfaceContainer);
  static Color get surfaceLayer =>
      _pick(AppDarkColors.surfaceLayer, AppLightColors.surfaceLayer);

  static Color get onSurface =>
      _pick(AppDarkColors.onSurface, AppLightColors.onSurface);
  static Color get onSurfaceVariant =>
      _pick(AppDarkColors.onSurfaceVariant, AppLightColors.onSurfaceVariant);
  static Color get onSurfaceVariantDim => _pick(
    AppDarkColors.onSurfaceVariantDim,
    AppLightColors.onSurfaceVariantDim,
  );
  static Color get disabled =>
      _pick(AppDarkColors.disabled, AppLightColors.disabled);

  static Color get goldAccent =>
      _pick(AppDarkColors.goldAccent, AppLightColors.goldAccent);
  static Color get goldAccentSoft =>
      _pick(AppDarkColors.goldAccentSoft, AppLightColors.goldAccentSoft);
  static Color get goldAccentDark =>
      _pick(AppDarkColors.goldAccentDark, AppLightColors.goldAccentDark);

  static Color get spiritualLight =>
      _pick(AppDarkColors.spiritualLight, AppLightColors.spiritualLight);
  static Color get spiritualBlue =>
      _pick(AppDarkColors.spiritualBlue, AppLightColors.spiritualBlue);
  static Color get spiritualGlow =>
      _pick(AppDarkColors.spiritualGlow, AppLightColors.spiritualGlow);

  static Color get success =>
      _pick(AppDarkColors.success, AppLightColors.success);
  static Color get warning =>
      _pick(AppDarkColors.warning, AppLightColors.warning);
  static Color get error => _pick(AppDarkColors.error, AppLightColors.error);
  static Color get info => _pick(AppDarkColors.info, AppLightColors.info);
  static Color get compassNorth =>
      _pick(AppDarkColors.compassNorth, AppLightColors.compassNorth);

  static Color get moon => _pick(AppDarkColors.moon, AppLightColors.moon);
  static Color get sunInner =>
      _pick(AppDarkColors.sunInner, AppLightColors.sunInner);
  static Color get sunOuter =>
      _pick(AppDarkColors.sunOuter, AppLightColors.sunOuter);
  static Color get sunCore =>
      _pick(AppDarkColors.sunCore, AppLightColors.sunCore);
  static Color get skyStar =>
      _pick(AppDarkColors.skyStar, AppLightColors.skyStar);
  static Color get skyCardOverlay =>
      _pick(AppDarkColors.skyCardOverlay, AppLightColors.skyCardOverlay);
  static Color get skyCardShadow =>
      _pick(AppDarkColors.skyCardShadow, AppLightColors.skyCardShadow);

  static Color get skyCardLabelBg =>
      _pick(AppDarkColors.skyCardLabelBg, AppLightColors.skyCardLabelBg);
  static Color get skyCardTimerBg =>
      _pick(AppDarkColors.skyCardTimerBg, AppLightColors.skyCardTimerBg);
  static Color get skyCardText =>
      _pick(AppDarkColors.skyCardText, AppLightColors.skyCardText);
  static Color get skyCardRingTrack =>
      _pick(AppDarkColors.skyCardRingTrack, AppLightColors.skyCardRingTrack);
  static Color get mosqueSilhouette =>
      _pick(AppDarkColors.mosqueSilhouette, AppLightColors.mosqueSilhouette);

  static List<Color> get skyFajr => isDark
      ? [
          AppDarkColors.skyFajr1,
          AppDarkColors.skyFajr2,
          AppDarkColors.skyFajr3,
          AppDarkColors.skyFajr4,
        ]
      : [
          AppLightColors.skyFajr1,
          AppLightColors.skyFajr2,
          AppLightColors.skyFajr3,
          AppLightColors.skyFajr4,
        ];
  static List<Color> get skySunrise => isDark
      ? [
          AppDarkColors.skySunrise1,
          AppDarkColors.skySunrise2,
          AppDarkColors.skySunrise3,
          AppDarkColors.skySunrise4,
        ]
      : [
          AppLightColors.skySunrise1,
          AppLightColors.skySunrise2,
          AppLightColors.skySunrise3,
          AppLightColors.skySunrise4,
        ];
  static List<Color> get skyDhuhr => isDark
      ? [
          AppDarkColors.skyDhuhr1,
          AppDarkColors.skyDhuhr2,
          AppDarkColors.skyDhuhr3,
          AppDarkColors.skyDhuhr4,
        ]
      : [
          AppLightColors.skyDhuhr1,
          AppLightColors.skyDhuhr2,
          AppLightColors.skyDhuhr3,
          AppLightColors.skyDhuhr4,
        ];
  static List<Color> get skyAsr => isDark
      ? [
          AppDarkColors.skyAsr1,
          AppDarkColors.skyAsr2,
          AppDarkColors.skyAsr3,
          AppDarkColors.skyAsr4,
        ]
      : [
          AppLightColors.skyAsr1,
          AppLightColors.skyAsr2,
          AppLightColors.skyAsr3,
          AppLightColors.skyAsr4,
        ];
  static List<Color> get skyMaghrib => isDark
      ? [
          AppDarkColors.skyMaghrib1,
          AppDarkColors.skyMaghrib2,
          AppDarkColors.skyMaghrib3,
          AppDarkColors.skyMaghrib4,
        ]
      : [
          AppLightColors.skyMaghrib1,
          AppLightColors.skyMaghrib2,
          AppLightColors.skyMaghrib3,
          AppLightColors.skyMaghrib4,
        ];
  static List<Color> get skyIsha => isDark
      ? [
          AppDarkColors.skyIsha1,
          AppDarkColors.skyIsha2,
          AppDarkColors.skyIsha3,
          AppDarkColors.skyIsha4,
        ]
      : [
          AppLightColors.skyIsha1,
          AppLightColors.skyIsha2,
          AppLightColors.skyIsha3,
          AppLightColors.skyIsha4,
        ];

  static Color get adhkarMorning =>
      _pick(AppDarkColors.adhkarMorning, AppLightColors.adhkarMorning);
  static Color get adhkarEvening =>
      _pick(AppDarkColors.adhkarEvening, AppLightColors.adhkarEvening);
  static Color get adhkarSleep =>
      _pick(AppDarkColors.adhkarSleep, AppLightColors.adhkarSleep);
  static Color get adhkarWakeup =>
      _pick(AppDarkColors.adhkarWakeup, AppLightColors.adhkarWakeup);
  static Color get adhkarPrayer =>
      _pick(AppDarkColors.adhkarPrayer, AppLightColors.adhkarPrayer);
  static Color get adhkarMosque =>
      _pick(AppDarkColors.adhkarMosque, AppLightColors.adhkarMosque);

  static Color get outline =>
      _pick(AppDarkColors.outline, AppLightColors.outline);
  static Color get outlineVariant =>
      _pick(AppDarkColors.outlineVariant, AppLightColors.outlineVariant);
  static Color get divider =>
      _pick(AppDarkColors.divider, AppLightColors.divider);
  static Color get shadow => _pick(Colors.black, const Color(0xFF0B1C2E));

  static LinearGradient get primaryGradient =>
      isDark ? AppDarkColors.primaryGradient : AppLightColors.primaryGradient;
}
