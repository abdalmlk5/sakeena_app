import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/features/home/presentation/widgets/circular_countdown_painter.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_text_styles.dart';
import 'prayer_timer_text.dart';

class RadiantPrayerName extends StatefulWidget {
  final String prayerName;
  final DateTime targetTime;
  final bool isCountingUp;
  final String prayerTime;
  final String label;
  final double progress;
  final Duration duration;
  final DateTime? currentTime;

  const RadiantPrayerName({
    super.key,
    required this.prayerName,
    required this.targetTime,
    required this.isCountingUp,
    required this.prayerTime,
    required this.label,
    required this.progress,
    required this.duration,
    this.currentTime,
  });

  @override
  State<RadiantPrayerName> createState() => _RadiantPrayerNameState();
}

class _RadiantPrayerNameState extends State<RadiantPrayerName>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    _pulse = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // 1. Progress Ring
        SizedBox(
          width: 260.r,
          height: 260.r,
          child: CustomPaint(
            painter: CircularCountdownPainter(
              progress: widget.progress,
              strokeWidth: 4.r,
              trackColor: AppColors.skyCardRingTrack,
              progressColor: AppColors.goldAccent.withValues(alpha: 0.5),
            ),
          ),
        ),

        // 2. Pulse Effect
        AnimatedBuilder(
          animation: _pulse,
          builder: (context, child) {
            return Stack(
              alignment: Alignment.center,
              children: List.generate(3, (i) {
                return Container(
                  width: 140.r + (i * 30.r * _pulse.value),
                  height: 140.r + (i * 30.r * _pulse.value),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.goldAccent.withValues(
                      alpha: 0.05 - (i * 0.015),
                    ),
                  ),
                );
              }),
            );
          },
        ),

        // 3. Central Content
        SizedBox(
          width: 240.r,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.skyCardLabelBg,
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: AppColors.goldAccent.withValues(
                            alpha: AppColors.isDark ? 0.4 : 0.3,
                          ),
                          width: 0.8,
                        ),
                      ),
                      child: Text(
                        widget.label,
                        style: AppTextStyles.labelSmall.copyWith(
                          color: AppColors.isDark
                              ? AppColors.goldAccentSoft
                              : AppColors.goldAccentDark,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 8.h),

              // Prayer Name with Shader
              FittedBox(
                fit: BoxFit.scaleDown,
                child: ShaderMask(
                  shaderCallback: (bounds) => LinearGradient(
                    colors: AppColors.isDark
                        ? [
                            AppColors.goldAccentSoft,
                            AppColors.goldAccent,
                            AppColors.goldAccentDark,
                          ]
                        : [
                            AppColors.goldAccentDark,
                            AppColors.goldAccent,
                            AppColors.goldAccentDark,
                          ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ).createShader(bounds),
                  child: Text(
                    widget.prayerName,
                    style: AppTextStyles.arabicDisplay.copyWith(
                      fontSize: 48.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      shadows: [
                        Shadow(
                          color: AppColors.skyCardShadow.withValues(
                            alpha: AppColors.isDark ? 0.4 : 0.1,
                          ),
                          offset: const Offset(0, 3),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Countdown Label
              Container(
                margin: EdgeInsets.symmetric(vertical: 6.h),
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: AppColors.skyCardTimerBg,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: AppColors.skyCardText.withValues(
                      alpha: AppColors.isDark ? 0.08 : 0.05,
                    ),
                    width: 0.5,
                  ),
                ),
                child: Text(
                  widget.isCountingUp
                      ? AppStrings.homeTimePassed.toUpperCase()
                      : AppStrings.homeTimeRemaining.toUpperCase(),
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.skyCardText.withValues(alpha: 0.55),
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                  ),
                ),
              ),

              // Timer
              FittedBox(
                fit: BoxFit.scaleDown,
                child: PrayerTimerText(
                  duration: widget.duration,
                  style: AppTextStyles.arabicDisplay.copyWith(
                    fontSize: 28.sp,
                    color: AppColors.skyCardText,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              SizedBox(height: 4.h),

              // Static Prayer Time
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  widget.prayerTime,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.skyCardText.withValues(alpha: 0.9),
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
