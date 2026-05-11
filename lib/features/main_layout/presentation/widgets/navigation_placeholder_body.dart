import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';
import 'package:sakeena_app/core/widgets/geometric_pattern_painter.dart';

class NavigationPlaceholderBody extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const NavigationPlaceholderBody({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background Pattern
        Positioned.fill(
          child: CustomPaint(
            painter: GeometricPatternPainter(
              patternColor: AppColors.goldAccent,
              opacity: AppColors.isDark ? 0.03 : 0.08,
            ),
          ),
        ),
        // Content
        SafeArea(
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Elegant Icon Container
                  Container(
                    padding: EdgeInsets.all(32.r),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.goldAccent.withValues(alpha: 0.05),
                      border: Border.all(
                        color: AppColors.goldAccent.withValues(alpha: 0.1),
                        width: 1,
                      ),
                    ),
                    child: Icon(
                      icon,
                      size: 64.r,
                      color: AppColors.goldAccent.withValues(alpha: 0.8),
                    ),
                  ),
                  SizedBox(height: 32.h),
                  // Title
                  Text(
                    title,
                    style: AppTextStyles.headlineUI.copyWith(
                      fontSize: 28.sp,
                      color: AppColors.onSurface,
                      letterSpacing: 0.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12.h),
                  // Subtitle
                  Text(
                    subtitle,
                    style: AppTextStyles.labelSmall.copyWith(
                      fontSize: 15.sp,
                      color: AppColors.onSurfaceVariantDim,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 48.h),
                  // Coming Soon Badge
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: AppColors.goldAccent.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Text(
                      AppStrings.comingSoon.toUpperCase(),
                      style: AppTextStyles.labelMediumGold.copyWith(
                        fontSize: 12.sp,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
