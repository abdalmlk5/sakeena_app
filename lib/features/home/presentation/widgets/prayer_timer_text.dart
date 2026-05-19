import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';

import '../../../../core/utils/number_helper.dart';

class PrayerTimerText extends StatelessWidget {
  final Duration duration;
  final TextStyle style;

  const PrayerTimerText({
    super.key,
    required this.duration,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    final absD = duration.abs();
    final h = absD.inHours;
    final m = absD.inMinutes.remainder(60);
    final s = absD.inSeconds.remainder(60);

    final numberStyle = style.copyWith(
      fontSize: 34.sp,
      fontWeight: FontWeight.w900,
      color: style.color,
      letterSpacing: -1,
    );
    final unitStyle = style.copyWith(
      fontSize: 16.sp,
      fontWeight: FontWeight.w400,
      color: style.color?.withValues(alpha: 0.6),
    );
    final secondStyle = style.copyWith(
      fontSize: 22.sp,
      fontWeight: FontWeight.w300,
      color: style.color?.withValues(alpha: 0.8),
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (h > 0) ...[
          Text(NumberHelper.format(h, context), style: numberStyle),
          Padding(
            padding: EdgeInsets.only(bottom: 6.h, right: 4.w, left: 4.w),
            child: Text(AppStrings.hourAbbr, style: unitStyle),
          ),
        ],
        Text(NumberHelper.format(m, context), style: numberStyle),
        Padding(
          padding: EdgeInsets.only(bottom: 6.h, right: 4.w, left: 4.w),
          child: Text(AppStrings.minuteAbbr, style: unitStyle),
        ),
        SizedBox(width: 8.w),
        Padding(
          padding: EdgeInsets.only(bottom: 4.h),
          child: Text(NumberHelper.format(s, context), style: secondStyle),
        ),
      ],
    );
  }
}
