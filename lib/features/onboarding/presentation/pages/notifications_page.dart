import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';
import 'package:sakeena_app/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:sakeena_app/features/onboarding/presentation/widgets/custom_toggle_switch.dart';
import 'package:sakeena_app/features/onboarding/presentation/widgets/painters/notification_painter.dart';

class NotificationsPage extends StatelessWidget {
  final double pageOffset;

  const NotificationsPage({super.key, required this.pageOffset});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final illustrationOffset = (pageOffset - 2) * -0.25 * screenWidth;
    final textOffset = (pageOffset - 2) * 0.08 * screenWidth;
    final cubit = context.read<OnboardingCubit>();

    return Column(
      children: [
        // ILLUSTRATION AREA
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.38,
          width: double.infinity,
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(28.r),
              bottomRight: Radius.circular(28.r),
            ),
            child: Transform.translate(
              offset: Offset(illustrationOffset, 0),
              child: Container(
                color: AppColors.surface,
                child: CustomPaint(
                  painter: NotificationPainter(
                    primaryColor: AppColors.goldAccent,
                    surfaceColor: AppColors.surface,
                    containerColor: AppColors.surfaceContainer,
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
                    AppStrings.ob3Title,
                    style: AppTextStyles.headlineUI.copyWith(fontSize: 22.sp),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    AppStrings.ob3Subtitle,
                    style: AppTextStyles.bodyMediumGrey.copyWith(
                      fontSize: 13.sp,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 24.h),

                  // TOGGLES
                  BlocBuilder<OnboardingCubit, OnboardingState>(
                    builder: (context, state) {
                      return Column(
                        children: [
                          _NotifToggleRow(
                            label: AppStrings.ob3NotifAdhan,
                            value: state.notifAdhan,
                            onChanged: (_) => cubit.toggleNotifAdhan(),
                          ),
                          _NotifToggleRow(
                            label: AppStrings.ob3NotifPre,
                            value: state.notifPreAdhan,
                            onChanged: (_) => cubit.toggleNotifPreAdhan(),
                          ),
                          _NotifToggleRow(
                            label: AppStrings.ob3NotifIqama,
                            value: state.notifIqama,
                            onChanged: (_) => cubit.toggleNotifIqama(),
                          ),
                        ],
                      );
                    },
                  ),

                  SizedBox(height: 12.h),
                  Text(
                    AppStrings.ob3Note,
                    style: AppTextStyles.labelSmall.copyWith(
                      fontSize: 12.sp,
                      color: AppColors.onSurfaceVariantDim.withValues(
                        alpha: 0.6,
                      ),
                    ),
                    textAlign: TextAlign.center,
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
}

class _NotifToggleRow extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _NotifToggleRow({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54.h,
      margin: EdgeInsets.only(bottom: 10.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.outline, width: 0.5),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.labelMediumWhite.copyWith(fontSize: 13.sp),
            ),
          ),
          CustomToggleSwitch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}
