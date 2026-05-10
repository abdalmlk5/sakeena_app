import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';
import 'package:sakeena_app/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:sakeena_app/features/onboarding/presentation/widgets/painters/welcome_painter.dart';

class WelcomePage extends StatelessWidget {
  final double pageOffset;

  const WelcomePage({super.key, required this.pageOffset});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final illustrationOffset = (pageOffset - 0) * -0.25 * screenWidth;
    final textOffset = (pageOffset - 0) * 0.08 * screenWidth;

    return Column(
      children: [
        // ILLUSTRATION AREA
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.52,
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
                  painter: WelcomePainter(
                    primaryColor: AppColors.goldAccent,
                    surfaceColor: AppColors.surface,
                    layerColor: AppColors.surfaceLayer,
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
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 28.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    AppStrings.ob1Title,
                    style:
                        (context.locale.languageCode == 'ar'
                                ? AppTextStyles.displaySpiritual
                                : AppTextStyles.headlineUI)
                            .copyWith(
                              fontSize: 26.sp,
                              color: AppColors.onSurface,
                            ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 14.h),
                  Text(
                    AppStrings.ob1Subtitle,
                    style: AppTextStyles.bodyMediumGrey.copyWith(
                      fontSize: 14.sp,
                      color: AppColors.onSurfaceVariantDim,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 120.h), // space for bottom buttons
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
