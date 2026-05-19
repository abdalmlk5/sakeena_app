import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';

class ManualLocationRequired extends StatelessWidget {
  final VoidCallback onSelectCity;

  const ManualLocationRequired({super.key, required this.onSelectCity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 32.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 100.r,
                  height: 100.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.goldAccent.withValues(alpha: 0.1),
                    border: Border.all(
                      color: AppColors.goldAccent.withValues(alpha: 0.3),
                      width: 0.5,
                    ),
                  ),
                  child: Icon(
                    Icons.location_city_outlined,
                    size: 48.r,
                    color: AppColors.goldAccent,
                  ),
                ),
                SizedBox(height: 32.h),
                Text(
                  AppStrings.manualLocationTitle,
                  style: AppTextStyles.arabicDisplay.copyWith(fontSize: 22.sp),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 12.h),
                Text(
                  AppStrings.manualLocationBody,
                  style: AppTextStyles.body.copyWith(
                    fontSize: 14.sp,
                    color: AppColors.onSurfaceVariantDim,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 32.h),
                SizedBox(
                  width: double.infinity,
                  height: 52.h,
                  child: ElevatedButton.icon(
                    onPressed: onSelectCity,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.goldAccent,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    icon: Icon(Icons.search_rounded, size: 20.r),
                    label: Text(
                      // ,
                      AppStrings.manualLocationBtn,
                      style: AppTextStyles.label.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
