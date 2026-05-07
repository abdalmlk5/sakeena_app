import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';
import 'package:sakeena_app/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:sakeena_app/features/onboarding/presentation/widgets/painters/theme_painter.dart';
import 'package:sakeena_app/features/onboarding/presentation/widgets/theme_preview_card.dart';

class ThemeSelectionPage extends StatelessWidget {
  final double pageOffset;

  const ThemeSelectionPage({super.key, required this.pageOffset});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final illustrationOffset = (pageOffset - 3) * -0.25 * screenWidth;
    final textOffset = (pageOffset - 3) * 0.08 * screenWidth;
    final cubit = context.read<OnboardingCubit>();

    return Column(
      children: [
        // ILLUSTRATION AREA
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.36,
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
                child: BlocBuilder<OnboardingCubit, OnboardingState>(
                  buildWhen: (previous, current) =>
                      previous.selectedTheme != current.selectedTheme,
                  builder: (context, state) {
                    return CustomPaint(
                      painter: ThemePainter(
                        primaryColor: AppColors.goldAccent(context),
                        darkBgColor: const Color(0xFF0B1C2E),
                        lightBgColor: const Color(0xFFF7F2EA),
                        selectedMode: state.selectedTheme,
                      ),
                    );
                  },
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
                    'ob4_title'.tr(),
                    style: AppTextStyles.headlineUI.copyWith(fontSize: 22.sp),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'ob4_subtitle'.tr(),
                    style: AppTextStyles.bodyMediumGrey.copyWith(
                      fontSize: 13.sp,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 32.h),

                  // THEME CARDS
                  BlocBuilder<OnboardingCubit, OnboardingState>(
                    builder: (context, state) {
                      return Row(
                        children: [
                          Expanded(
                            child: ThemePreviewCard(
                              mode: ThemeMode.dark,
                              isSelected: state.selectedTheme == ThemeMode.dark,
                              onTap: () => cubit.setTheme(ThemeMode.dark),
                              label: 'ob4_dark'.tr(),
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: ThemePreviewCard(
                              mode: ThemeMode.light,
                              isSelected:
                                  state.selectedTheme == ThemeMode.light,
                              onTap: () => cubit.setTheme(ThemeMode.light),
                              label: 'ob4_light'.tr(),
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: ThemePreviewCard(
                              mode: ThemeMode.system,
                              isSelected:
                                  state.selectedTheme == ThemeMode.system,
                              onTap: () => cubit.setTheme(ThemeMode.system),
                              label: 'ob4_system'.tr(),
                            ),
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
}
