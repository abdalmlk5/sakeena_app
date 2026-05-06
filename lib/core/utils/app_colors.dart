import 'package:flutter/material.dart';

abstract class AppColors {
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
