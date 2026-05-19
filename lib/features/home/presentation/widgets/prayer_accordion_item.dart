import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';
import 'package:sakeena_app/core/utils/number_helper.dart';
import 'package:sakeena_app/features/home/domain/entities/prayer_notif_settings_entity.dart';
import 'package:sakeena_app/features/home/domain/entities/prayer_times_entity.dart';

import 'prayer_notif_bottom_sheet.dart';

class PrayerAccordionItem extends StatelessWidget {
  final PrayerName prayerName;
  final DateTime prayerTime;
  final bool isActive;
  final bool isExpanded;
  final VoidCallback onTap;
  final PrayerNotifSettingsEntity settings;
  final Function(PrayerNotifSettingsEntity) onSettingsChanged;

  const PrayerAccordionItem({
    super.key,
    required this.prayerName,
    required this.prayerTime,
    required this.isActive,
    required this.isExpanded,
    required this.onTap,
    required this.settings,
    required this.onSettingsChanged,
  });

  bool get _isSunrise => prayerName == PrayerName.sunrise;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.goldAccent.withValues(alpha: 0.08)
            : AppColors.surface,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: isActive
              ? AppColors.goldAccent.withValues(alpha: 0.6)
              : isExpanded
              ? AppColors.goldAccent.withValues(alpha: 0.3)
              : AppColors.outline.withValues(alpha: 0.2),
          width: isActive ? 1.2 : 0.8,
        ),
      ),
      child: Column(
        children: [
          // ── HEADER ROW ──
          GestureDetector(
            onTap: _isSunrise ? null : onTap,
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
              child: Row(
                children: [
                  // Prayer Icon
                  Container(
                    width: 40.r,
                    height: 40.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isActive
                          ? AppColors.goldAccent.withValues(alpha: 0.15)
                          : AppColors.surfaceContainer,
                    ),
                    child: Icon(
                      prayerName.icon,
                      size: 20.r,
                      color: isActive
                          ? AppColors.goldAccent
                          : AppColors.onSurfaceVariantDim,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  // Prayer Name and Time
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          prayerName.name,
                          style: AppTextStyles.label.copyWith(
                            fontSize: 15.sp,
                            color: isActive
                                ? AppColors.goldAccent
                                : AppColors.onSurface,
                            fontWeight: isActive
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          NumberHelper.formatString(
                            DateFormat.jm(
                              context.locale.languageCode,
                            ).format(prayerTime),
                            context,
                          ),
                          style: AppTextStyles.caption.copyWith(
                            fontSize: 12.sp,
                            color: isActive
                                ? AppColors.goldAccent.withValues(alpha: 0.8)
                                : AppColors.onSurfaceVariantDim,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Expansion Arrow
                  if (!_isSunrise)
                    AnimatedRotation(
                      turns: isExpanded ? 0.5 : 0.0,
                      duration: const Duration(milliseconds: 300),
                      child: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 20.r,
                        color: isActive
                            ? AppColors.goldAccent
                            : AppColors.outline,
                      ),
                    ),
                  if (isActive) ...[
                    SizedBox(width: 8.w),
                    Container(
                      width: 6.r,
                      height: 6.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.goldAccent,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),

          // ── EXPANDED CONTENT ──
          ClipRect(
            child: AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: isExpanded && !_isSunrise
                  ? _buildExpandedContent(context)
                  : const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpandedContent(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
      child: Column(
        children: [
          Divider(color: AppColors.divider, height: 1, thickness: 0.8),
          SizedBox(height: 12.h),
          // Quick Toggles
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _QuickToggle(
                icon: Icons.campaign_outlined,
                label: AppStrings.homeAdhanNotif,
                value: settings.adhanEnabled,
                onChanged: (v) =>
                    onSettingsChanged(settings.copyWith(adhanEnabled: v)),
              ),
              _QuickToggle(
                icon: Icons.alarm_outlined,
                label: AppStrings.homePreAdhanNotif,
                value: settings.preAdhanEnabled,
                onChanged: (v) =>
                    onSettingsChanged(settings.copyWith(preAdhanEnabled: v)),
              ),
              _QuickToggle(
                icon: Icons.timer_outlined,
                label: AppStrings.homeIqamaNotif,
                value: settings.iqamaEnabled,
                onChanged: (v) =>
                    onSettingsChanged(settings.copyWith(iqamaEnabled: v)),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          // Full Settings Button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _openFullSettings(context),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.goldAccent,
                side: BorderSide(
                  color: AppColors.goldAccent.withValues(alpha: 0.4),
                  width: 0.5,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 10.h),
              ),
              icon: Icon(Icons.tune_rounded, size: 16.r),
              label: Text(
                AppStrings.homePrayerSettings,
                style: AppTextStyles.label.copyWith(
                  fontSize: 13.sp,
                  color: AppColors.goldAccent,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openFullSettings(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      useSafeArea: true,
      builder: (_) => PrayerNotifBottomSheet(
        prayer: prayerName,
        prayerTime: prayerTime,
        initialSettings: settings,
        onSave: onSettingsChanged,
      ),
    );
  }
}

class _QuickToggle extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _QuickToggle({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 44.r,
            height: 44.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: value
                  ? AppColors.goldAccent.withValues(alpha: 0.15)
                  : AppColors.surfaceLayer,
              border: Border.all(
                color: value
                    ? AppColors.goldAccent
                    : AppColors.outline.withValues(alpha: 0.3),
                width: value ? 1.2 : 0.8,
              ),
            ),
            child: Icon(
              icon,
              size: 20.r,
              color: value
                  ? AppColors.goldAccent
                  : AppColors.onSurfaceVariantDim,
            ),
          ),
          SizedBox(height: 6.h),
          SizedBox(
            width: 70.w,
            child: Text(
              label,
              style: AppTextStyles.caption.copyWith(
                fontSize: 10.sp,
                color: value
                    ? AppColors.goldAccent
                    : AppColors.onSurfaceVariantDim,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
