import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Centralized Typography system for the Sakeena App.
///
/// We use a dual-font strategy:
/// 1. Noto Serif: For spiritual and reading content.
/// 2. Manrope: For functional UI and navigation.
abstract class AppTextStyles {
  // ─── Spiritual Text (Noto Serif) ───

  static TextStyle get displaySpiritual => GoogleFonts.notoSerif(
    fontSize: 32.sp,
    fontWeight: FontWeight.w600,
    height: 1.4,
    letterSpacing: 0.02 * 32, // 0.02em
    color: AppColors.onSurface,
  );

  static TextStyle get bodyReading => GoogleFonts.notoSerif(
    fontSize: 18.sp,
    fontWeight: FontWeight.w400,
    height: 1.8,
    color: AppColors.onSurface,
  );

  // ─── UI Text (Manrope) ───

  static TextStyle get headlineUI => GoogleFonts.manrope(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.onSurface,
  );

  static TextStyle get bodyUI => GoogleFonts.manrope(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    height: 1.6,
    color: AppColors.onSurface,
  );

  static TextStyle get labelSmall => GoogleFonts.manrope(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    height: 1.2,
    letterSpacing: 0.05 * 12, // 0.05em
    color: AppColors.onSurfaceVariant,
  );

  // Helper for custom styles if needed while maintaining the font family
  static TextStyle manrope({
    required double fontSize,
    FontWeight fontWeight = FontWeight.w400,
    Color? color,
    double? height,
  }) => GoogleFonts.manrope(
    fontSize: fontSize.sp,
    fontWeight: fontWeight,
    color: color ?? AppColors.onSurface,
    height: height,
  );
}
