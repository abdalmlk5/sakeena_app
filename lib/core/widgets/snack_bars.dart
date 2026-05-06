import 'package:flutter/material.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';

/// Utility helpers to create consistent SnackBars across the app.
class SnackBars {
  const SnackBars();

  /// Convenience helper: clears current snackbars then shows a success snackbar.
  void showSuccess(BuildContext context, String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Convenience helper: clears current snackbars then shows an error snackbar.
  void showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

/// Singleton instance to use across the app (use `snackBars.showSuccess(...)`).
const snackBars = SnackBars();
