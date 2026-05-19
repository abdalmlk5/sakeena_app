import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/number_helper.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';
import 'package:sakeena_app/core/widgets/geometric_pattern_painter.dart';
import 'package:sakeena_app/features/home/domain/entities/prayer_times_entity.dart';
import 'package:sakeena_app/features/home/presentation/widgets/circular_countdown_painter.dart';

import 'prayer_timer_text.dart';

class HeroPrayerCard extends StatelessWidget {
  final PrayerTimesEntity today;

  const HeroPrayerCard({super.key, required this.today});

  @override
  Widget build(BuildContext context) {
    final displayInfo = today.getDisplayInfo();
    final hijriDate = context.locale.languageCode == 'ar'
        ? today.hijriDate
        : today.hijriDateEn;

    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.surfaceContainer, AppColors.surface],
        ),
        borderRadius: BorderRadius.circular(28.r),
        border: Border.all(
          color: AppColors.goldAccent.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28.r),
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: GeometricPatternPainter(
                  patternColor: AppColors.goldAccent,
                  opacity: 0.06,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(24.r),
              child: Column(
                children: [
                  Text(
                    hijriDate,
                    style: AppTextStyles.caption.copyWith(
                      fontSize: 13.sp,
                      color: AppColors.goldAccent,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    displayInfo.label,
                    style: AppTextStyles.label.copyWith(
                      fontSize: 13.sp,
                      color: AppColors.onSurfaceVariantDim,
                      letterSpacing: 1,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    displayInfo.prayer.name,
                    style: AppTextStyles.displaySpiritual.copyWith(
                      color: AppColors.goldAccent,
                      fontSize: 32.sp,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.55,
                    height: MediaQuery.of(context).size.width * 0.55,
                    child: CustomPaint(
                      painter: CircularCountdownPainter(
                        progress: displayInfo.progress,
                        strokeWidth: 6.r,
                        trackColor: AppColors.outline.withValues(alpha: 0.2),
                        progressColor: AppColors.goldAccent,
                      ),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            PrayerTimerText(
                              duration: displayInfo.duration,
                              style: AppTextStyles.arabicDisplay.copyWith(
                                color: AppColors.onSurface,
                                fontSize: 24.sp,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              NumberHelper.formatString(
                                DateFormat.jm(
                                  context.locale.languageCode,
                                ).format(displayInfo.targetTime),
                                context,
                              ),
                              style: AppTextStyles.caption.copyWith(
                                fontSize: 13.sp,
                                color: AppColors.onSurfaceVariantDim,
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
          ],
        ),
      ),
    );
  }
}
