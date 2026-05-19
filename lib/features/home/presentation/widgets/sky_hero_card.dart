import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/features/home/presentation/cubit/prayer_cubit.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_text_styles.dart';
import '../../domain/entities/prayer_times_entity.dart';
import 'radiant_prayer_name.dart';
import 'sky_painter.dart';

class SkyHeroCard extends StatelessWidget {
  final PrayerTimesEntity today;

  const SkyHeroCard({super.key, required this.today});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PrayerCubit>();

    return ValueListenableBuilder<PrayerDisplayInfo?>(
      valueListenable: cubit.displayInfoNotifier,
      builder: (context, displayInfo, _) {
        if (displayInfo == null) return const SizedBox.shrink();

        return Container(
          margin: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28.r),
            boxShadow: [
              BoxShadow(
                color: AppColors.skyCardShadow,
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28.r),
            child: SizedBox(
              height: 360.h,
              width: double.infinity,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: SkyPainter(
                        prayer: displayInfo.prayer,
                        progress: displayInfo.progress,
                        isDark: AppColors.isDark,
                        isSunriseWindow: displayInfo.isSunriseWindow,
                      ),
                    ),
                  ),
                  if (AppColors.isDark)
                    Positioned.fill(
                      child: IgnorePointer(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                AppColors.skyCardOverlay.withValues(alpha: 0.1),
                                AppColors.skyCardOverlay,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    top: 16.h,
                    left: 16.w,
                    right: 16.w,
                    child: Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20.r),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 14.w,
                              vertical: 6.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.skyCardLabelBg,
                              borderRadius: BorderRadius.circular(20.r),
                              border: Border.all(
                                color: AppColors.skyCardText.withValues(
                                  alpha: AppColors.isDark ? 0.1 : 0.08,
                                ),
                                width: 0.8,
                              ),
                            ),
                            child: Text(
                              context.locale.languageCode == 'ar'
                                  ? today.hijriDate
                                  : today.hijriDateEn,
                              style: AppTextStyles.labelSmall.copyWith(
                                color: AppColors.skyCardText.withValues(
                                  alpha: 0.85,
                                ),
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 40.h),
                      child: RadiantPrayerName(
                        prayerName: displayInfo.prayer.name,
                        targetTime: displayInfo.targetTime,
                        isCountingUp: displayInfo.isCountingUp,
                        prayerTime: _formatTime(
                          displayInfo.targetTime,
                          context,
                        ),
                        label: displayInfo.label,
                        progress: displayInfo.progress,
                        duration: displayInfo.duration,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _formatTime(DateTime time, BuildContext context) {
    return DateFormat.jm(context.locale.languageCode).format(time);
  }
}
