import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sakeena_app/core/utils/app_assets.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';
import 'package:sakeena_app/core/utils/number_helper.dart';
import 'package:sakeena_app/features/home/domain/entities/prayer_times_entity.dart';

class PrayerListItem extends StatelessWidget {
  final PrayerName prayerName;
  final DateTime prayerTime;
  final bool isNext;
  final VoidCallback? onNotifTap;

  const PrayerListItem({
    super.key,
    required this.prayerName,
    required this.prayerTime,
    this.isNext = false,
    this.onNotifTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: isNext
            ? AppColors.goldAccent.withValues(alpha: 0.08)
            : AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isNext
              ? AppColors.goldAccent.withValues(alpha: 0.3)
              : AppColors.outline.withValues(alpha: 0.1),
          width: 1,
        ),
        boxShadow: isNext
            ? [
                BoxShadow(
                  color: AppColors.goldAccent.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Row(
        children: [
          _buildIcon(),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _prayerLocName(prayerName),
                  style: AppTextStyles.label.copyWith(
                    fontSize: 16.sp,
                    color: isNext ? AppColors.goldAccent : AppColors.onSurface,
                    fontWeight: isNext ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
                if (isNext) ...[
                  SizedBox(height: 2.h),
                  Text(
                    AppStrings.homeNextPrayer,
                    style: AppTextStyles.caption.copyWith(
                      fontSize: 11.sp,
                      color: AppColors.goldAccent.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ],
            ),
          ),
          Text(
            NumberHelper.formatString(
              TimeOfDay.fromDateTime(prayerTime).format(context),
              context,
            ),
            style: AppTextStyles.label.copyWith(
              fontSize: 16.sp,
              color: isNext ? AppColors.goldAccent : AppColors.onSurface,
              fontWeight: isNext ? FontWeight.w700 : FontWeight.w600,
            ),
          ),
          SizedBox(width: 12.w),
          IconButton(
            onPressed: onNotifTap,
            icon: Icon(
              Icons.notifications_none_rounded,
              size: 20.r,
              color: isNext
                  ? AppColors.goldAccent
                  : AppColors.onSurfaceVariantDim,
            ),
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  Widget _buildIcon() {
    final dynamic iconEntry = _getPrayerIcon(prayerName);

    return Container(
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: isNext
            ? AppColors.goldAccent.withValues(alpha: 0.12)
            : AppColors.surfaceContainer,
        shape: BoxShape.circle,
      ),
      child: _buildSmartIcon(iconEntry),
    );
  }

  dynamic _getPrayerIcon(PrayerName p) {
    switch (p) {
      case PrayerName.fajr:
        return AppIcons.fajrIcon;
      case PrayerName.sunrise:
        return AppIcons.sunriseIcon;
      case PrayerName.dhuhr:
        return AppIcons.dhuhrIcon;
      case PrayerName.asr:
        return AppIcons.asrIcon;
      case PrayerName.maghrib:
        return AppIcons.maghribIcon;
      case PrayerName.isha:
        return AppIcons.ishaIcon;
    }
  }

  Widget _buildSmartIcon(dynamic iconEntry) {
    final color = isNext ? AppColors.goldAccent : AppColors.onSurfaceVariantDim;

    if (iconEntry is IconData) {
      return Icon(iconEntry, size: 22.r, color: color);
    } else if (iconEntry is String) {
      return SvgPicture.asset(
        iconEntry,
        width: 22.r,
        height: 22.r,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      );
    }
    return SizedBox(width: 22.r, height: 22.r);
  }

  String _prayerLocName(PrayerName p) {
    switch (p) {
      case PrayerName.fajr:
        return AppStrings.homeFajr;
      case PrayerName.sunrise:
        return AppStrings.homeSunrise;
      case PrayerName.dhuhr:
        return AppStrings.homeDhuhr;
      case PrayerName.asr:
        return AppStrings.homeAsr;
      case PrayerName.maghrib:
        return AppStrings.homeMaghrib;
      case PrayerName.isha:
        return AppStrings.homeIsha;
    }
  }
}
