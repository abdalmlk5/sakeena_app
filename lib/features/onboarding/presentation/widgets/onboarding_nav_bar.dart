import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';

class OnboardingNavBar extends StatelessWidget {
  final int currentPage;
  final VoidCallback onNext;
  final VoidCallback onBack;

  const OnboardingNavBar({
    super.key,
    required this.currentPage,
    required this.onNext,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(left: 24.w, right: 24.w, bottom: 24.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // NEXT / GET STARTED BUTTON
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: SizedBox(
                key: ValueKey(currentPage),
                width: double.infinity,
                height: 56.h,
                child: ElevatedButton(
                  onPressed: onNext,
                  child: Text(
                    currentPage == 3
                        ? AppStrings.onboardingDone
                        : AppStrings.onboardingNext,
                  ),
                ),
              ),
            ),
            SizedBox(height: 12.h),

            // BACK BUTTON
            AnimatedOpacity(
              opacity: currentPage > 0 ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 250),
              child: TextButton(
                onPressed: currentPage > 0 ? onBack : null,
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.onSurfaceVariantDim,
                  textStyle: AppTextStyles.labelSmall.copyWith(fontSize: 13.sp),
                ),
                child: Text(
                  currentPage > 0 ? '← ${AppStrings.onboardingBack}' : '',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
