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
  // ─── Spiritual (Amiri) ───
  static TextStyle get displaySpiritual => GoogleFonts.amiri(
    fontSize: 32.sp,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: AppColors.onSurface,
  );

  static TextStyle get bodyReading => GoogleFonts.amiri(
    fontSize: 18.sp,
    fontWeight: FontWeight.w400,
    height: 1.8,
    color: AppColors.onSurface,
  );

  static TextStyle get arabicDisplay => GoogleFonts.amiri(
    fontSize: 28.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.onSurface,
  );

  // ─── UI ───
  static TextStyle get displayLargeGoldSerif => GoogleFonts.amiri(
    fontSize: 48.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.goldAccent,
    letterSpacing: 2,
  );

  static TextStyle get headlineUI => GoogleFonts.amiri(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.onSurface,
  );

  static TextStyle get titleLargeWhite => GoogleFonts.amiri(
    fontSize: 22.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.onSurface,
  );

  static TextStyle get bodyUI => GoogleFonts.amiri(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    height: 1.6,
    color: AppColors.onSurface,
  );

  static TextStyle get hintUI => GoogleFonts.amiri(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    height: 1.6,
    color: AppColors.onSurfaceVariantDim,
  );

  static TextStyle get body => GoogleFonts.amiri(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.onSurface,
  );

  static TextStyle get bodyMediumGrey => GoogleFonts.amiri(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.onSurfaceVariant,
  );

  static TextStyle get label => GoogleFonts.amiri(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.onSurface,
  );

  static TextStyle get labelMediumWhite => GoogleFonts.amiri(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.onSurface,
  );

  static TextStyle get labelMediumGrey => GoogleFonts.amiri(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.onSurfaceVariantDim,
  );

  static TextStyle get labelMediumGold => GoogleFonts.amiri(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.goldAccent,
  );

  static TextStyle get labelSmall => GoogleFonts.amiri(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    height: 1.2,
    color: AppColors.onSurfaceVariant,
  );

  static TextStyle get caption => GoogleFonts.amiri(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.onSurfaceVariant,
  );

  static TextStyle get snackBarText => GoogleFonts.amiri(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.onSurface,
  );

  static TextStyle get buttonDark => GoogleFonts.amiri(
    fontSize: 16.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.background,
  );

  static TextStyle get buttonWhite => GoogleFonts.amiri(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.onSurface,
  );

  // helper لو محتاج Amiri بـ specs مختلفة تماماً
  static TextStyle amiri({
    required double fontSize,
    FontWeight fontWeight = FontWeight.w400,
    Color? color,
    double? height,
  }) => GoogleFonts.amiri(
    fontSize: fontSize.sp,
    fontWeight: fontWeight,
    color: color ?? AppColors.onSurface,
    height: height,
  );
}
