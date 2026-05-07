import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';
import 'package:sakeena_app/features/splash/presentation/cubit/splash_cubit.dart';
import 'package:sakeena_app/features/splash/presentation/widgets/animated_logo.dart';
import 'package:sakeena_app/features/splash/presentation/widgets/geometric_pattern_painter.dart';
import 'package:sakeena_app/features/splash/presentation/widgets/pulsing_dots.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _textController;
  late Animation<double> _nameFade;
  late Animation<Offset> _nameSlide;
  late Animation<double> _taglineFade;

  @override
  void initState() {
    super.initState();
    _textController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _nameFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _textController,
        curve: const Interval(0.0, 1.0, curve: Curves.easeIn),
      ),
    );

    _nameSlide = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _textController,
            curve: const Interval(0.0, 1.0, curve: Curves.easeOut),
          ),
        );

    _taglineFade = CurvedAnimation(
      parent: _textController,
      curve: const Interval(0.3, 1.0, curve: Curves.easeIn),
    );

    Future.delayed(const Duration(milliseconds: 550), () {
      if (mounted) {
        _textController.forward();
      }
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, SplashState>(
      listener: (context, state) {
        if (state is SplashNavigateToOnboarding) {
          context.go('/onboarding');
        } else if (state is SplashNavigateToHome) {
          context.go('/home');
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background(context),
        body: Stack(
          children: [
            // LAYER 1 — GEOMETRIC PATTERN
            Positioned.fill(
              child: CustomPaint(
                painter: GeometricPatternPainter(
                  patternColor: AppColors.goldAccent(context),
                  opacity: 0.06,
                ),
              ),
            ),

            // LAYER 2 — SOFT GLOW BEHIND LOGO
            Positioned.fill(
              child: Center(
                child: Container(
                  width: 260.w,
                  height: 260.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.goldAccent(context).withOpacity(0.04),
                  ),
                ),
              ),
            ),

            // LAYER 3 — MAIN CONTENT COLUMN
            SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const AnimatedLogo(size: 160.0),
                  SizedBox(height: 28.h),

                  // APP NAME (Arabic)
                  FadeTransition(
                    opacity: _nameFade,
                    child: SlideTransition(
                      position: _nameSlide,
                      child: Text(
                        'سكينة',
                        style: AppTextStyles.displaySpiritual.copyWith(
                          fontSize: 34.sp,
                          color: AppColors.onSurface(context),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 6.h),

                  // CROSS-LANGUAGE LABEL
                  FadeTransition(
                    opacity: _nameFade,
                    child: Text(
                      'Sakeena',
                      style: AppTextStyles.labelMediumGold.copyWith(
                        fontSize: 14.sp,
                        color: AppColors.goldAccent(context),
                        letterSpacing: 2.0,
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),

                  // TAGLINE
                  FadeTransition(
                    opacity: _taglineFade,
                    child: Text(
                      'splash_tagline'.tr(),
                      style: AppTextStyles.labelSmall.copyWith(
                        fontSize: 13.sp,
                        color: AppColors.onSurfaceVariantDim(context),
                      ),
                    ),
                  ),

                  const Spacer(),

                  // PULSING DOTS
                  PulsingDots(
                    dotColor: AppColors.goldAccent(context),
                    dotSize: 8.0,
                  ),
                  SizedBox(height: 48.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
