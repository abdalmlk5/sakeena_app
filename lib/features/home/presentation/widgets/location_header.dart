import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';

class LocationHeader extends StatelessWidget {
  final String cityName;
  final VoidCallback onChangeTap;

  const LocationHeader({
    super.key,
    required this.cityName,
    required this.onChangeTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                Icons.location_on_rounded,
                size: 15.r,
                color: AppColors.goldAccent,
              ),
              SizedBox(width: 4.w),
              Text(
                cityName,
                style: AppTextStyles.label.copyWith(
                  fontSize: 15.sp,
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: onChangeTap,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: AppColors.goldAccent.withValues(alpha: 0.6),
                  width: 0.5,
                ),
              ),
              child: Text(
                AppStrings.homeChangeCity,
                style: AppTextStyles.caption.copyWith(
                  fontSize: 13.sp,
                  color: AppColors.onSurface.withValues(alpha: 0.8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
