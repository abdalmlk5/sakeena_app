import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';
import 'package:sakeena_app/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:sakeena_app/features/onboarding/presentation/widgets/painters/location_painter.dart';

class LocationPage extends StatelessWidget {
  final double pageOffset;

  const LocationPage({
    super.key,
    required this.pageOffset,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final illustrationOffset = (pageOffset - 1) * -0.25 * screenWidth;
    final textOffset = (pageOffset - 1) * 0.08 * screenWidth;
    final cubit = context.read<OnboardingCubit>();

    return Column(
      children: [
        // ILLUSTRATION AREA
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.40,
          width: double.infinity,
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(28.r),
              bottomRight: Radius.circular(28.r),
            ),
            child: Transform.translate(
              offset: Offset(illustrationOffset, 0),
              child: Container(
                color: AppColors.surface(context),
                child: CustomPaint(
                  painter: LocationPainter(
                    primaryColor: AppColors.goldAccent(context),
                    surfaceColor: AppColors.surface(context),
                    containerColor: AppColors.surfaceContainer(context),
                  ),
                ),
              ),
            ),
          ),
        ),

        // TEXT AREA
        Expanded(
          child: Transform.translate(
            offset: Offset(textOffset, 0),
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  SizedBox(height: 24.h),
                  Text(
                    'ob2_title'.tr(),
                    style: AppTextStyles.headlineUI.copyWith(fontSize: 22.sp),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'ob2_subtitle'.tr(),
                    style: AppTextStyles.bodyMediumGrey.copyWith(fontSize: 13.sp),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 32.h),

                  // OPTION CARDS
                  BlocBuilder<OnboardingCubit, OnboardingState>(
                    builder: (context, state) {
                      return Column(
                        children: [
                          _buildOptionCard(
                            context,
                            title: 'ob2_option_gps'.tr(),
                            icon: Icons.my_location_rounded,
                            isSelected: state.locationChoice == 0,
                            onTap: () => cubit.setLocationChoice(0),
                          ),
                          SizedBox(height: 12.h),
                          _buildOptionCard(
                            context,
                            title: 'ob2_option_manual'.tr(),
                            icon: Icons.search_rounded,
                            isSelected: state.locationChoice == 1,
                            onTap: () => cubit.setLocationChoice(1),
                          ),
                        ],
                      );
                    },
                  ),
                  SizedBox(height: 120.h),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOptionCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        height: 58.h,
        decoration: BoxDecoration(
          color: AppColors.surface(context),
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: isSelected ? AppColors.goldAccent(context) : AppColors.outline(context),
            width: isSelected ? 1.5 : 0.5,
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Row(
          children: [
            Icon(icon, color: AppColors.goldAccent(context), size: 22.r),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.labelMediumWhite.copyWith(
                  fontSize: 13.sp,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ),
            _SelectionBadge(isSelected: isSelected),
          ],
        ),
      ),
    );
  }
}

class _SelectionBadge extends StatelessWidget {
  final bool isSelected;

  const _SelectionBadge({required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      width: 20.r,
      height: 20.r,
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected ? AppColors.goldAccent(context) : Colors.transparent,
        border: Border.all(
          color: isSelected ? AppColors.goldAccent(context) : AppColors.outline(context),
          width: 1.5,
        ),
      ),
      child: isSelected
          ? Icon(Icons.check, size: 12.r, color: AppColors.background(context))
          : null,
    );
  }
}
