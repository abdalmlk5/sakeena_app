import 'package:flutter/material.dart';

abstract class AppColors {
  // ─── Background & Surface ───
  static const Color background = Color(0xFF131315);
  static const Color surface = Color(0xFF131315);
  static const Color surfaceDim = Color(0xFF131315);
  static const Color surfaceBright = Color(0xFF39393B);

  static const Color surfaceContainerLowest = Color(0xFF0D0E10);
  static const Color surfaceContainerLow = Color(0xFF1B1B1D);
  static const Color surfaceContainer = Color(0xFF1F2021);
  static const Color surfaceContainerHigh = Color(0xFF292A2B);
  static const Color surfaceContainerHighest = Color(0xFF343536);

  static const Color onSurface = Color(0xFFE4E2E4);
  static const Color onSurfaceVariant = Color(0xFFC4C6CD);

  // ─── Primary (Blue/Navy) ───
  static const Color primary = Color(0xFFB7C8E0);
  static const Color onPrimary = Color(0xFF223144);
  static const Color primaryContainer = Color(0xFF0B1C2E);
  static const Color onPrimaryContainer = Color(0xFF75859B);
  static const Color inversePrimary = Color(0xFF506074);

  // ─── Secondary (Gold Accent) ───
  static const Color secondary = Color(0xFFE6C364);
  static const Color onSecondary = Color(0xFF3D2E00);
  static const Color secondaryContainer = Color(0xFF785D00);
  static const Color onSecondaryContainer = Color(0xFFFDD977);

  // ─── Tertiary (Silver/Ethereal) ───
  static const Color tertiary = Color(0xFFBDC8D3);
  static const Color onTertiary = Color(0xFF27323B);
  static const Color tertiaryContainer = Color(0xFF121C25);
  static const Color onTertiaryContainer = Color(0xFF7A858F);

  // ─── Error ───
  static const Color error = Color(0xFFFFB4AB);
  static const Color onError = Color(0xFF690005);
  static const Color errorContainer = Color(0xFF93000A);
  static const Color onErrorContainer = Color(0xFFFFDAD6);

  // ─── Outline ───
  static const Color outline = Color(0xFF8E9197);
  static const Color outlineVariant = Color(0xFF44474C);

  // ─── Specialty Brand Colors (from specs) ───
  static const Color goldAccent = Color(0xFFC9A84C);
  static const Color surfaceLayer = Color(0xFF162A3D);
  static const Color silverText = Color(0xFFD9E4F0);
}
