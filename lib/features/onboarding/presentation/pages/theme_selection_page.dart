import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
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
          height:
              MediaQuery.of(context).size.height * 0.32, // Reduced from 0.36
          width: double.infinity,
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(32.r),
              bottomRight: Radius.circular(32.r),
            ),
            child: Transform.translate(
              offset: Offset(illustrationOffset, 0),
              child: Container(
                color: AppColors.surface,
                child: BlocBuilder<OnboardingCubit, OnboardingState>(
                  buildWhen: (previous, current) =>
                      previous.selectedTheme != current.selectedTheme,
                  builder: (context, state) {
                    return CustomPaint(
                      painter: ThemePainter(
                        primaryColor: AppColors.goldAccent,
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
            child: BlocBuilder<OnboardingCubit, OnboardingState>(
              buildWhen: (previous, current) =>
                  previous.selectedTheme != current.selectedTheme ||
                  previous.selectedLanguage != current.selectedLanguage,
              builder: (context, state) {
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Column(
                    children: [
                      SizedBox(height: 24.h),
                      // THEME SELECTION SECTION
                      _buildSectionHeader(
                        AppStrings.ob4Title,
                        AppStrings.ob4Subtitle,
                      ),
                      SizedBox(height: 16.h),
                      Row(
                        children: [
                          Expanded(
                            child: ThemePreviewCard(
                              mode: ThemeMode.dark,
                              isSelected: state.selectedTheme == ThemeMode.dark,
                              onTap: () => cubit.setTheme(ThemeMode.dark),
                              label: AppStrings.ob4Dark,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: ThemePreviewCard(
                              mode: ThemeMode.light,
                              isSelected:
                                  state.selectedTheme == ThemeMode.light,
                              onTap: () => cubit.setTheme(ThemeMode.light),
                              label: AppStrings.ob4Light,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: ThemePreviewCard(
                              mode: ThemeMode.system,
                              isSelected:
                                  state.selectedTheme == ThemeMode.system,
                              onTap: () => cubit.setTheme(ThemeMode.system),
                              label: AppStrings.ob4System,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 28.h),
                      // LANGUAGE SELECTION SECTION
                      _buildSectionHeader(AppStrings.ob4LanguageTitle, null),
                      SizedBox(height: 16.h),
                      Row(
                        children: [
                          Expanded(
                            child: _LanguageCard(
                              label: 'العربية',
                              subLabel: AppStrings.arabic,
                              isSelected:
                                  state.selectedLanguage.languageCode == 'ar',
                              onTap: () => cubit.setLanguage(
                                context,
                                const Locale('ar'),
                              ),
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: _LanguageCard(
                              label: 'English',
                              subLabel: AppStrings.english,
                              isSelected:
                                  state.selectedLanguage.languageCode == 'en',
                              onTap: () => cubit.setLanguage(
                                context,
                                const Locale('en'),
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Extra bottom padding to ensure content is above the "Get Started" button
                      SizedBox(height: 140.h),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, String? subtitle) {
    return Column(
      children: [
        Text(
          title,
          style: AppTextStyles.headlineUI.copyWith(
            fontSize: 19.sp,
          ), // Slightly smaller
          textAlign: TextAlign.center,
        ),
        if (subtitle != null) ...[
          SizedBox(height: 2.h),
          Text(
            subtitle,
            style: AppTextStyles.labelSmall.copyWith(
              color: AppColors.onSurfaceVariantDim,
              fontSize: 12.sp,
            ),
            textAlign: TextAlign.center,
          ),
        ],
        SizedBox(height: 8.h),
        Container(
          width: 28.w,
          height: 2.5.h,
          decoration: BoxDecoration(
            color: AppColors.goldAccent,
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
      ],
    );
  }
}

class _LanguageCard extends StatelessWidget {
  final String label;
  final String subLabel;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageCard({
    required this.label,
    required this.subLabel,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected ? AppColors.goldAccent : AppColors.outline,
            width: isSelected ? 1.5 : 0.5,
          ),
          color: isSelected
              ? AppColors.goldAccent.withValues(alpha: 0.05)
              : AppColors.surface,
        ),
        child: Column(
          children: [
            Text(
              label,
              style: AppTextStyles.displaySpiritual.copyWith(
                fontSize: 18.sp,
                color: isSelected ? AppColors.goldAccent : AppColors.onSurface,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              subLabel,
              style: AppTextStyles.labelSmall.copyWith(
                fontSize: 11.sp,
                color: isSelected
                    ? AppColors.goldAccent.withValues(alpha: 0.7)
                    : AppColors.onSurfaceVariantDim,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
