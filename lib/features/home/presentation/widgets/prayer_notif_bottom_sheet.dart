import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';
import 'package:sakeena_app/features/home/domain/entities/prayer_notif_settings_entity.dart';
import 'package:sakeena_app/features/home/domain/entities/prayer_times_entity.dart';
import 'package:sakeena_app/features/home/presentation/widgets/minutes_picker_row.dart';

class PrayerNotifBottomSheet extends StatefulWidget {
  final PrayerName prayer;
  final DateTime prayerTime;
  final PrayerNotifSettingsEntity initialSettings;
  final ValueChanged<PrayerNotifSettingsEntity> onSave;

  const PrayerNotifBottomSheet({
    super.key,
    required this.prayer,
    required this.prayerTime,
    required this.initialSettings,
    required this.onSave,
  });

  @override
  State<PrayerNotifBottomSheet> createState() => _PrayerNotifBottomSheetState();
}

class _PrayerNotifBottomSheetState extends State<PrayerNotifBottomSheet> {
  late PrayerNotifSettingsEntity _settings;

  @override
  void initState() {
    super.initState();
    _settings = widget.initialSettings;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        border: Border(
          top: BorderSide(
            color: AppColors.goldAccent.withValues(alpha: 0.3),
            width: 0.5,
          ),
        ),
      ),
      padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 32.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: Center(
              child: Container(
                width: 36.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: AppColors.outline,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.prayer.name,
                    style: AppTextStyles.arabicDisplay.copyWith(
                      fontSize: 22.sp,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    TimeOfDay.fromDateTime(widget.prayerTime).format(context),
                    style: AppTextStyles.caption.copyWith(
                      fontSize: 13.sp,
                      color: AppColors.onSurfaceVariantDim,
                    ),
                  ),
                ],
              ),
              Container(
                width: 44.r,
                height: 44.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.goldAccent.withValues(alpha: 0.12),
                ),
                child: Icon(
                  widget.prayer.icon,
                  size: 22.r,
                  color: AppColors.goldAccent,
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          _ToggleRow(
            title: AppStrings.homeAdhanNotif,
            icon: Icons.campaign_outlined,
            value: _settings.adhanEnabled,
            onChanged: (v) =>
                setState(() => _settings = _settings.copyWith(adhanEnabled: v)),
          ),
          SizedBox(height: 12.h),
          _ToggleRow(
            title: AppStrings.homePreAdhanNotif,
            icon: Icons.alarm_outlined,
            value: _settings.preAdhanEnabled,
            onChanged: (v) => setState(
              () => _settings = _settings.copyWith(preAdhanEnabled: v),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            child: _settings.preAdhanEnabled
                ? Padding(
                    padding: EdgeInsets.only(top: 8.h),
                    child: MinutesPickerRow(
                      selected: _settings.preAdhanMinutes,
                      label: AppStrings.homePreAdhanMin,
                      options: const [5, 10, 15, 20, 30],
                      onChanged: (v) => setState(
                        () =>
                            _settings = _settings.copyWith(preAdhanMinutes: v),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          SizedBox(height: 12.h),
          _ToggleRow(
            title: AppStrings.homeIqamaNotif,
            icon: Icons.timer_outlined,
            value: _settings.iqamaEnabled,
            onChanged: (v) =>
                setState(() => _settings = _settings.copyWith(iqamaEnabled: v)),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            child: _settings.iqamaEnabled
                ? Padding(
                    padding: EdgeInsets.only(top: 8.h),
                    child: MinutesPickerRow(
                      selected: _settings.iqamaMinutes,
                      label: AppStrings.homeIqamaMin,
                      options: const [5, 10, 15, 20, 30],
                      onChanged: (v) => setState(
                        () => _settings = _settings.copyWith(iqamaMinutes: v),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          SizedBox(height: 28.h),
          SizedBox(
            width: double.infinity,
            height: 52.h,
            child: ElevatedButton(
              onPressed: () {
                widget.onSave(_settings);
                Navigator.pop(context);
              },
              child: Text(AppStrings.homeSave),
            ),
          ),
        ],
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleRow({
    required this.title,
    required this.icon,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20.r, color: AppColors.onSurfaceVariantDim),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.label.copyWith(fontSize: 13.sp),
            ),
          ),
          _CustomToggle(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

class _CustomToggle extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const _CustomToggle({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 44.w,
        height: 24.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: value ? AppColors.goldAccent : AppColors.outline,
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 200),
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 18.r,
            height: 18.r,
            margin: EdgeInsets.symmetric(horizontal: 3.w),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
