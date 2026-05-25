import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/theme/theme_cubit.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_text_styles.dart';
import '../../domain/entities/prayer_times_entity.dart';
import 'radiant_prayer_name.dart';
import 'sky_painter.dart';

/// 🧪 DEBUG VERSION of SkyHeroCard
class SkyHeroCard extends StatefulWidget {
  final PrayerTimesEntity today;

  const SkyHeroCard({super.key, required this.today});

  @override
  State<SkyHeroCard> createState() => _SkyHeroCardState();
}

class _SkyHeroCardState extends State<SkyHeroCard> {
  // 🧪 Debug Global States
  static int _testIndex = -1;
  static const bool _showDebugTools = true;
  static const bool _enableAutoCycleOnReload = true;

  final List<String> _testStateNames = [
    "قبل الفجر (-20د)",
    "بعد الفجر (+5د)",
    "قبل الشروق (-10د)",
    "وقت الضحى",
    "قبل الظهر (-20د)",
    "بعد الظهر (+10د)",
    "قبل العصر (-20د)",
    "بعد العصر (+10د)",
    "قبل المغرب (-15د)",
    "بعد المغرب (+10د)",
    "قبل العشاء (-15د)",
    "بعد العشاء (+10د)",
  ];

  @override
  void reassemble() {
    super.reassemble();
    if (kDebugMode && _enableAutoCycleOnReload) {
      _nextTestState();
    }
  }

  void _nextTestState() {
    setState(() {
      _testIndex++;
    });
  }

  void _prevTestState() {
    setState(() {
      _testIndex = _testIndex <= 0 ? 11 : _testIndex - 1;
    });
  }

  void _resetTest() {
    setState(() {
      _testIndex = -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();

    if (kDebugMode && _showDebugTools && _testIndex != -1) {
      final testTimes = [
        widget.today.fajr.subtract(const Duration(minutes: 20)),
        widget.today.fajr.add(const Duration(minutes: 5)),
        widget.today.sunrise.subtract(const Duration(minutes: 10)),
        widget.today.sunrise.add(const Duration(minutes: 45)),
        widget.today.dhuhr.subtract(const Duration(minutes: 20)),
        widget.today.dhuhr.add(const Duration(minutes: 10)),
        widget.today.asr.subtract(const Duration(minutes: 20)),
        widget.today.asr.add(const Duration(minutes: 10)),
        widget.today.maghrib.subtract(const Duration(minutes: 15)),
        widget.today.maghrib.add(const Duration(minutes: 10)),
        widget.today.isha.subtract(const Duration(minutes: 15)),
        widget.today.isha.add(const Duration(minutes: 10)),
      ];
      now = testTimes[_testIndex % testTimes.length];
    }

    final displayInfo = widget.today.getDisplayInfo(now);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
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
                                  ? widget.today.hijriDate
                                  : widget.today.hijriDateEn,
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
                        currentTime: now,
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
        ),
        if (kDebugMode && _showDebugTools) _buildDebugPanel(now),
      ],
    );
  }

  Widget _buildDebugPanel(DateTime simTime) {
    final stateName = _testIndex == -1
        ? "الوقت الحقيقي"
        : _testStateNames[_testIndex % 12];

    return Container(
      margin: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 0),
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.goldAccent.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              _debugBtn(
                Icons.translate,
                () => context.setLocale(
                  context.locale.languageCode == 'ar'
                      ? const Locale('en')
                      : const Locale('ar'),
                ),
              ),
              SizedBox(width: 8.w),
              _debugBtn(
                AppColors.isDark ? Icons.light_mode : Icons.dark_mode,
                () => ThemeCubit.I.toggle(),
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    stateName,
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.onSurface,
                    ),
                  ),
                  Text(
                    _formatTime(simTime, context),
                    style: TextStyle(
                      fontSize: 9.sp,
                      color: AppColors.goldAccent,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _navBtn(Icons.arrow_back_ios_new, _prevTestState),
              TextButton(
                onPressed: _resetTest,
                child: Text(
                  "Reset",
                  style: TextStyle(color: Colors.red, fontSize: 11.sp),
                ),
              ),
              _navBtn(Icons.arrow_forward_ios, _nextTestState),
            ],
          ),
        ],
      ),
    );
  }

  Widget _debugBtn(IconData icon, VoidCallback onTap) => InkWell(
    onTap: onTap,
    child: Container(
      padding: EdgeInsets.all(6.r),
      decoration: BoxDecoration(
        color: AppColors.goldAccent.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Icon(icon, size: 18.r, color: AppColors.goldAccent),
    ),
  );

  Widget _navBtn(IconData icon, VoidCallback onTap) => ElevatedButton(
    onPressed: onTap,
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.goldAccent,
      minimumSize: Size(60.w, 32.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
    ),
    child: Icon(icon, size: 14.r, color: Colors.white),
  );

  String _formatTime(DateTime time, BuildContext context) {
    return DateFormat.jm(context.locale.languageCode).format(time);
  }
}
