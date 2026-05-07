import 'package:flutter/material.dart';

import '../theme/theme_cubit.dart';

bool get _isDark => ThemeCubit.I.isDark;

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

  // ─── Borders & Dividers ───
  static const Color outline = Color(0xFF2A3B4F); // border
  static const Color outlineVariant = Color(0xFF1F2E40); // borderSoft
  static const Color divider = Color(0xFF1B2A3A);

  // ─── Gradients ───
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF0B1C2E), Color(0xFF162A3D)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

abstract class AppLightColors {
  static const Color background = Color(0xFFF7F2EA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceContainer = Color(0xFFFEF9F3);
  static const Color surfaceLayer = Color(0xFFEDE6DB);

  static const Color onSurface = Color(0xFF0B1C2E);
  static const Color onSurfaceVariant = Color(0xFF2A4A65);
  static const Color onSurfaceVariantDim = Color(0xFF6B8399);
  static const Color disabled = Color(0xFFA8BAC8);

  static const Color goldAccent = Color(0xFFB8892A);
  static const Color goldAccentSoft = Color(0xFFCFA040);
  static const Color goldAccentDark = Color(0xFF8A6518);

  static const Color spiritualLight = Color(0xFF1A3A5C);
  static const Color spiritualBlue = Color(0xFF2D6DA3);
  static const Color spiritualGlow = Color(0xFF4A8FC4);

  static const Color success = Color(0xFF2A7A2E);
  static const Color warning = Color(0xFFB86A00);
  static const Color error = Color(0xFFC52828);
  static const Color info = Color(0xFF1558B8);

  static const Color outline = Color(0xFFCFC5B0);
  static const Color outlineVariant = Color(0xFFE4DAC8);
  static const Color divider = Color(0xFFEAE2D5);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFF7F2EA), Color(0xFFEDE6DB)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

/// Helper that returns the appropriate color based on current [Theme]
abstract class AppColors {
  static Color get background =>
      _isDark ? AppDarkColors.background : AppLightColors.background;

  static Color get surface =>
      _isDark ? AppDarkColors.surface : AppLightColors.surface;

  static Color get surfaceContainer => _isDark
      ? AppDarkColors.surfaceContainer
      : AppLightColors.surfaceContainer;

  static Color get surfaceLayer =>
      _isDark ? AppDarkColors.surfaceLayer : AppLightColors.surfaceLayer;

  static Color get onSurface =>
      _isDark ? AppDarkColors.onSurface : AppLightColors.onSurface;

  static Color get onSurfaceVariant => _isDark
      ? AppDarkColors.onSurfaceVariant
      : AppLightColors.onSurfaceVariant;

  static Color get onSurfaceVariantDim => _isDark
      ? AppDarkColors.onSurfaceVariantDim
      : AppLightColors.onSurfaceVariantDim;

  static Color get disabled =>
      _isDark ? AppDarkColors.disabled : AppLightColors.disabled;

  static Color get goldAccent =>
      _isDark ? AppDarkColors.goldAccent : AppLightColors.goldAccent;

  static Color get goldAccentSoft =>
      _isDark ? AppDarkColors.goldAccentSoft : AppLightColors.goldAccentSoft;

  static Color get goldAccentDark =>
      _isDark ? AppDarkColors.goldAccentDark : AppLightColors.goldAccentDark;

  static Color get spiritualLight =>
      _isDark ? AppDarkColors.spiritualLight : AppLightColors.spiritualLight;

  static Color get spiritualBlue =>
      _isDark ? AppDarkColors.spiritualBlue : AppLightColors.spiritualBlue;

  static Color get spiritualGlow =>
      _isDark ? AppDarkColors.spiritualGlow : AppLightColors.spiritualGlow;

  static Color get success =>
      _isDark ? AppDarkColors.success : AppLightColors.success;

  static Color get warning =>
      _isDark ? AppDarkColors.warning : AppLightColors.warning;

  static Color get error =>
      _isDark ? AppDarkColors.error : AppLightColors.error;

  static Color get info => _isDark ? AppDarkColors.info : AppLightColors.info;

  static Color get outline =>
      _isDark ? AppDarkColors.outline : AppLightColors.outline;

  static Color get outlineVariant =>
      _isDark ? AppDarkColors.outlineVariant : AppLightColors.outlineVariant;

  static Color get divider =>
      _isDark ? AppDarkColors.divider : AppLightColors.divider;
}
