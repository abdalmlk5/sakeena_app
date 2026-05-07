import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

abstract class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,

      // Backgrounds
      scaffoldBackgroundColor: AppColors.background,
      // AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTextStyles.headlineUI,
        iconTheme: IconThemeData(color: AppColors.onSurface),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: AppColors.surfaceContainer,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.r),
          side: BorderSide(color: AppColors.outlineVariant, width: 1),
        ),
      ),

      // Button Themes
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.goldAccent,
          foregroundColor: AppColors.background, // Deep Navy text on gold
          textStyle: AppTextStyles.buttonDark,
          elevation: 0,
          minimumSize: Size(double.infinity, 56.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
      ),

      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        hintStyle: AppTextStyles.hintUI,
        prefixIconColor: AppColors.onSurfaceVariantDim,
        suffixIconColor: AppColors.onSurfaceVariantDim,
        border: _border(AppColors.outlineVariant),
        enabledBorder: _border(
          AppColors.goldAccentDark,
        ), // Elegant subtle gold border
        focusedBorder: _border(
          AppColors.goldAccent,
          width: 2.0,
        ), // Increased thickness on focus
        errorBorder: _border(AppColors.error),
      ),

      // Divider Theme
      dividerTheme: DividerThemeData(
        color: AppColors.divider,
        thickness: 1,
        space: 1,
      ),

      // Snack Bar Theme
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.surfaceLayer,
        behavior: SnackBarBehavior.floating,
        elevation: 4,
        insetPadding: EdgeInsets.all(16.r),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
          side: BorderSide(color: AppColors.outlineVariant, width: 1),
        ),
        contentTextStyle: AppTextStyles.snackBarText,
      ),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      scaffoldBackgroundColor: AppLightColors.background,

      appBarTheme: AppBarTheme(
        backgroundColor: AppLightColors.background,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTextStyles.headlineUI.copyWith(
          color: AppLightColors.onSurface,
        ),
        iconTheme: const IconThemeData(color: AppLightColors.onSurface),
      ),

      cardTheme: CardThemeData(
        color: AppLightColors.surfaceContainer,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.r),
          side: const BorderSide(
            color: AppLightColors.outlineVariant,
            width: 1,
          ),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppLightColors.goldAccent,
          foregroundColor: AppLightColors.surface,
          textStyle: AppTextStyles.buttonDark,
          elevation: 0,
          minimumSize: Size(double.infinity, 56.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppLightColors.surface,
        contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        hintStyle: AppTextStyles.hintUI.copyWith(
          color: AppLightColors.onSurfaceVariantDim,
        ),
        prefixIconColor: AppLightColors.onSurfaceVariantDim,
        suffixIconColor: AppLightColors.onSurfaceVariantDim,
        border: _border(AppLightColors.outlineVariant),
        enabledBorder: _border(AppLightColors.goldAccentDark),
        focusedBorder: _border(AppLightColors.goldAccent, width: 2.0),
        errorBorder: _border(AppLightColors.error),
      ),

      dividerTheme: const DividerThemeData(
        color: AppLightColors.divider,
        thickness: 1,
        space: 1,
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppLightColors.surfaceLayer,
        behavior: SnackBarBehavior.floating,
        elevation: 4,
        insetPadding: EdgeInsets.all(16.r),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
          side: const BorderSide(
            color: AppLightColors.outlineVariant,
            width: 1,
          ),
        ),
        contentTextStyle: AppTextStyles.snackBarText.copyWith(
          color: AppLightColors.onSurface,
        ),
      ),
    );
  }

  static OutlineInputBorder _border(Color color, {double width = 1.0}) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(color: color, width: width),
      );
}
