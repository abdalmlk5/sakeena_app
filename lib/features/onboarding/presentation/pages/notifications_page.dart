import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';
import 'package:sakeena_app/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:sakeena_app/features/onboarding/presentation/widgets/custom_toggle_switch.dart';
import 'package:sakeena_app/features/onboarding/presentation/widgets/painters/notification_painter.dart';

class NotificationsPage extends StatelessWidget {
  final double pageOffset;

  const NotificationsPage({
    super.key,
    required this.pageOffset,
  });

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
                color: AppColors.surface(context),
                child: CustomPaint(
                  painter: NotificationPainter(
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
                    'ob3_title'.tr(),
                    style: AppTextStyles.headlineUI.copyWith(fontSize: 22.sp),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'ob3_subtitle'.tr(),
                    style: AppTextStyles.bodyMediumGrey.copyWith(fontSize: 13.sp),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 24.h),

                  // TOGGLES
                  BlocBuilder<OnboardingCubit, OnboardingState>(
                    builder: (context, state) {
                      return Column(
                        children: [
                          _NotifToggleRow(
                            label: 'ob3_notif_adhan'.tr(),
                            value: state.notifAdhan,
                            onChanged: (_) => cubit.toggleNotifAdhan(),
                          ),
                          _NotifToggleRow(
                            label: 'ob3_notif_pre'.tr(),
                            value: state.notifPreAdhan,
                            onChanged: (_) => cubit.toggleNotifPreAdhan(),
                          ),
                          _NotifToggleRow(
                            label: 'ob3_notif_iqama'.tr(),
                            value: state.notifIqama,
                            onChanged: (_) => cubit.toggleNotifIqama(),
                          ),
                        ],
                      );
                    },
                  ),

                  SizedBox(height: 12.h),
                  Text(
                    'ob3_note'.tr(),
                    style: AppTextStyles.labelSmall.copyWith(
                      fontSize: 12.sp,
                      color: AppColors.onSurfaceVariantDim(context).withOpacity(0.6),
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
        color: AppColors.surface(context),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.outline(context), width: 0.5),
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
