import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_text_styles.dart';
import '../../domain/entities/prayer_times_entity.dart';

class CacheExpiredScreen extends StatelessWidget {
  final PrayerTimesEntity? lastKnownToday;
  final VoidCallback onRetry;

  const CacheExpiredScreen({
    super.key,
    this.lastKnownToday,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            if (lastKnownToday != null)
              Container(
                margin: EdgeInsets.all(16.w),
                padding: EdgeInsets.all(14.w),
                decoration: BoxDecoration(
                  color: AppColors.warning.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(
                    color: AppColors.warning.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      color: AppColors.warning,
                      size: 20.r,
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text(
                        'البيانات المعروضة من الشهر السابق'
                            .tr(), // Or use a key
                        style: AppTextStyles.caption.copyWith(
                          fontSize: 12.sp,
                          color: AppColors.warning,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            Expanded(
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
                          color: AppColors.error.withValues(alpha: 0.08),
                          border: Border.all(
                            color: AppColors.error.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Icon(
                          Icons.wifi_off_rounded,
                          size: 48.r,
                          color: AppColors.error.withValues(alpha: 0.7),
                        ),
                      ),
                      SizedBox(height: 28.h),
                      Text(
                        'cache_expired_title'.tr(),
                        style: AppTextStyles.arabicDisplay.copyWith(
                          fontSize: 22.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        'cache_expired_body'.tr(),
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
                          onPressed: onRetry,
                          icon: Icon(Icons.refresh_rounded, size: 20.r),
                          label: Text('cache_retry'.tr()),
                        ),
                      ),
                    ],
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
