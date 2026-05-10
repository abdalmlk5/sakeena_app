import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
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
        backgroundColor: AppColors.background,
        body: Stack(
          children: [
            // LAYER 1 — GEOMETRIC PATTERN
            Positioned.fill(
              child: CustomPaint(
                painter: GeometricPatternPainter(
                  patternColor: AppColors.goldAccent,
                  opacity: AppColors.isDark ? 0.06 : 0.12,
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
                    color: AppColors.goldAccent.withValues(
                      alpha: AppColors.isDark ? 0.04 : 0.08,
                    ),
                  ),
                ),
              ),
            ),

            // LAYER 3 — MAIN CONTENT COLUMN
            SafeArea(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(),
                    const AnimatedLogo(size: 160.0),
                    SizedBox(height: 28.h),

                    // APP NAME (Arabic)
                    FadeTransition(
                      opacity: _nameFade,
                      child: SlideTransition(
                        position: _nameSlide,
                        child: Text(
                          AppStrings.appNameArabic,
                          style: AppTextStyles.displaySpiritual.copyWith(
                            fontSize: 34.sp,
                            color: AppColors.onSurface,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 6.h),

                    // CROSS-LANGUAGE LABEL
                    FadeTransition(
                      opacity: _nameFade,
                      child: Text(
                        AppStrings.appNameEnglish,
                        style: AppTextStyles.labelMediumGold.copyWith(
                          fontSize: 14.sp,
                          color: AppColors.goldAccent,
                          letterSpacing: 2.0,
                        ),
                      ),
                    ),
                    SizedBox(height: 10.h),

                    // TAGLINE
                    FadeTransition(
                      opacity: _taglineFade,
                      child: Text(
                        AppStrings.splashTagline,
                        style: AppTextStyles.labelSmall.copyWith(
                          fontSize: 13.sp,
                          color: AppColors.onSurfaceVariantDim,
                        ),
                      ),
                    ),

                    const Spacer(),

                    // PULSING DOTS
                    PulsingDots(dotColor: AppColors.goldAccent, dotSize: 12.0),
                    SizedBox(height: 48.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
