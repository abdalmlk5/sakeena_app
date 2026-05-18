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
      scaffoldBackgroundColor: AppDarkColors.background,

      // AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: AppDarkColors.background,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTextStyles.headlineUI.copyWith(
          color: AppDarkColors.onSurface,
        ),
        iconTheme: const IconThemeData(color: AppDarkColors.onSurface),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: AppDarkColors.surfaceContainer,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.r),
          side: const BorderSide(color: AppDarkColors.outlineVariant, width: 1),
        ),
      ),

      // Button Themes
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppDarkColors.goldAccent,
          foregroundColor: AppDarkColors.background,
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
        fillColor: AppDarkColors.surface,
        contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        hintStyle: AppTextStyles.hintUI.copyWith(
          color: AppDarkColors.onSurfaceVariantDim,
        ),
        prefixIconColor: AppDarkColors.onSurfaceVariantDim,
        suffixIconColor: AppDarkColors.onSurfaceVariantDim,
        border: _border(AppDarkColors.outlineVariant),
        enabledBorder: _border(AppDarkColors.goldAccentDark),
        focusedBorder: _border(AppDarkColors.goldAccent, width: 2.0),
        errorBorder: _border(AppDarkColors.error),
      ),

      // Switch Theme (Dark Mode)
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppDarkColors.goldAccent;
          }
          return AppDarkColors.onSurfaceVariantDim;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppDarkColors.goldAccent.withValues(alpha: 0.5);
          }
          return AppDarkColors.surfaceContainer;
        }),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
        overlayColor: WidgetStateProperty.all(
          AppDarkColors.goldAccent.withValues(alpha: 0.1),
        ),
      ),

      // Text Selection Theme
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: AppLightColors.goldAccent,
        selectionColor: AppLightColors.goldAccent.withValues(alpha: 0.3),
        selectionHandleColor: AppLightColors.goldAccent,
      ),

      // Divider Theme
      dividerTheme: const DividerThemeData(
        color: AppDarkColors.divider,
        thickness: 1,
        space: 1,
      ),

      // Snack Bar Theme
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppDarkColors.surfaceLayer,
        behavior: SnackBarBehavior.floating,
        elevation: 4,
        insetPadding: EdgeInsets.all(16.r),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
          side: const BorderSide(color: AppDarkColors.outlineVariant, width: 1),
        ),
        contentTextStyle: AppTextStyles.snackBarText.copyWith(
          color: AppDarkColors.onSurface,
        ),
      ),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      // Backgrounds
      scaffoldBackgroundColor: AppLightColors.background,

      // AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: AppLightColors.background,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTextStyles.headlineUI.copyWith(
          color: AppLightColors.onSurface,
        ),
        iconTheme: const IconThemeData(color: AppLightColors.onSurface),
      ),

      // Card Theme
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

      // Button Themes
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

      // Input Decoration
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

      // Switch Theme (Light Mode)
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppLightColors.goldAccent;
          }
          return AppLightColors.onSurfaceVariantDim;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppLightColors.goldAccent.withValues(alpha: 0.5);
          }
          return AppLightColors.surfaceLayer;
        }),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
        overlayColor: WidgetStateProperty.all(
          AppLightColors.goldAccent.withValues(alpha: 0.1),
        ),
      ),

      // Text Selection Theme
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: AppLightColors.goldAccent,
        selectionColor: AppLightColors.goldAccent.withValues(alpha: 0.3),
        selectionHandleColor: AppLightColors.goldAccent,
      ),

      // Divider Theme
      dividerTheme: const DividerThemeData(
        color: AppLightColors.divider,
        thickness: 1,
        space: 1,
      ),

      // Snack Bar Theme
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
