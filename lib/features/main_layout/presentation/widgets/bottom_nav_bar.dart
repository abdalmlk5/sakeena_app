import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';

import '../../../../core/utils/app_assets.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 82.h,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32.r),
          topRight: Radius.circular(32.r),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32.r),
          topRight: Radius.circular(32.r),
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: onTap,
          backgroundColor: AppColors.surface,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColors.goldAccent,
          unselectedItemColor: AppColors.onSurfaceVariantDim,
          selectedLabelStyle: AppTextStyles.labelSmall.copyWith(
            fontSize: 11.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.goldAccent,
          ),
          unselectedLabelStyle: AppTextStyles.labelSmall.copyWith(
            fontSize: 11.sp,
            color: AppColors.onSurfaceVariantDim,
          ),
          elevation: 0,
          items: [
            _buildNavItem(
              icon: AppIcons.homeIcon,
              label: AppStrings.home,
              index: 0,
            ),
            _buildNavItem(
              icon: AppIcons.quranIcon,
              label: AppStrings.quran,
              index: 1,
            ),
            _buildNavItem(
              icon: AppIcons.hadithIcon,
              label: AppStrings.hadith,
              index: 2,
            ),
            _buildNavItem(
              icon: AppIcons.adhkarIcon,
              label: AppStrings.adhkar,
              index: 3,
            ),
            _buildNavItem(
              icon: AppIcons.profileIcon,
              label: AppStrings.profile,
              index: 4,
            ),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem({
    required dynamic icon,
    required String label,
    required int index,
  }) {
    final isSelected = currentIndex == index;
    final color = isSelected
        ? AppColors.goldAccent
        : AppColors.onSurfaceVariantDim;

    return BottomNavigationBarItem(
      icon: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(vertical: 4.h),
        child: icon is String
            ? SvgPicture.asset(
                icon,
                width: isSelected ? 28.r : 24.r,
                height: isSelected ? 28.r : 24.r,
                colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
              )
            : Icon(
                icon as IconData,
                size: isSelected ? 28.r : 24.r,
                color: color,
              ),
      ),
      label: label,
    );
  }
}
