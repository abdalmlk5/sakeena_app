import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/number_helper.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_text_styles.dart';

class MinutesPickerRow extends StatelessWidget {
  final int selected;
  final String label;
  final List<int> options;
  final ValueChanged<int> onChanged;

  const MinutesPickerRow({
    super.key,
    required this.selected,
    required this.label,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: options.map((m) {
          final isSelected = m == selected;
          return GestureDetector(
            onTap: () => onChanged(m),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.only(right: 8.w),
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                color: isSelected
                    ? AppColors.goldAccent
                    : AppColors.surfaceLayer,
                border: Border.all(
                  color: isSelected ? AppColors.goldAccent : AppColors.outline,
                  width: 0.5,
                ),
              ),
              child: Text(
                context.locale.languageCode == 'ar'
                    ? '${NumberHelper.format(m, context)} $label'
                    : '$m $label',
                style: AppTextStyles.label.copyWith(
                  fontSize: 12.sp,
                  color: isSelected ? Colors.white : AppColors.onSurfaceVariant,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
