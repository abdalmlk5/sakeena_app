import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';

class ThemePreviewCard extends StatelessWidget {
  final ThemeMode mode;
  final bool isSelected;
  final VoidCallback onTap;
  final String label;

  const ThemePreviewCard({
    super.key,
    required this.mode,
    required this.isSelected,
    required this.onTap,
    required this.label,
  });

  Color _previewBgColor(BuildContext context, ThemeMode mode) {
    if (mode == ThemeMode.dark) return const Color(0xFF0B1C2E);
    if (mode == ThemeMode.light) return const Color(0xFFF7F2EA);
    return MediaQuery.of(context).platformBrightness == Brightness.dark
        ? const Color(0xFF0B1C2E)
        : const Color(0xFFF7F2EA);
  }

  Color _previewTextColor(BuildContext context, ThemeMode mode) {
    if (mode == ThemeMode.dark) return const Color(0xFFEAEAEA);
    if (mode == ThemeMode.light) return const Color(0xFF0B1C2E);
    return MediaQuery.of(context).platformBrightness == Brightness.dark
        ? const Color(0xFFEAEAEA)
        : const Color(0xFF0B1C2E);
  }

  @override
  Widget build(BuildContext context) {
    final goldColor = const Color(0xFFC9A84C);
    final bgColor = _previewBgColor(context, mode);
    final textColor = _previewTextColor(context, mode);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        height: 120.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected ? AppColors.goldAccent : AppColors.outline,
            width: isSelected ? 1.5 : 0.5,
          ),
          color: AppColors.surface,
        ),
        child: Column(
          children: [
            // MINI PHONE PREVIEW
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(14.r)),
                child: Container(
                  width: double.infinity,
                  color: bgColor,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 24.w,
                        height: 5.h,
                        color: goldColor,
                        margin: EdgeInsets.only(bottom: 4.h),
                      ),
                      Container(
                        width: 32.w,
                        height: 3.h,
                        color: textColor.withValues(alpha: 0.4),
                      ),
                      SizedBox(height: 4.h),
                      Container(
                        width: 24.w,
                        height: 3.h,
                        color: textColor.withValues(alpha: 0.25),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // LABEL
            SizedBox(
              height: 32.h,
              child: Center(
                child: Text(
                  label,
                  style: AppTextStyles.labelSmall.copyWith(
                    fontSize: 12.sp,
                    color: isSelected
                        ? AppColors.goldAccent
                        : AppColors.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
