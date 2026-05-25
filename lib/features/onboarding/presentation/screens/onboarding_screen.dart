import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';
import 'package:sakeena_app/core/widgets/geometric_pattern_painter.dart';
import 'package:sakeena_app/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:sakeena_app/features/onboarding/presentation/pages/location_page.dart';
import 'package:sakeena_app/features/onboarding/presentation/pages/notifications_page.dart';
import 'package:sakeena_app/features/onboarding/presentation/pages/theme_selection_page.dart';
import 'package:sakeena_app/features/onboarding/presentation/pages/welcome_page.dart';
import 'package:sakeena_app/features/onboarding/presentation/widgets/onboarding_nav_bar.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController _pageController;
  double _pageOffset = 0.0;

  @override
  void initState() {
    super.initState();
    final cubit = context.read<OnboardingCubit>();

    // استخدام Future.microtask لتجنب خطأ الـ context في الـ initState
    Future.microtask(() {
      if (mounted) {
        cubit.initLanguage(context.locale);
      }
    });

    final initialPage = cubit.state.currentPage;
    _pageController = PageController(initialPage: initialPage);
    _pageOffset = initialPage.toDouble();
    _pageController.addListener(() {
      if (_pageController.hasClients) {
        setState(() {
          _pageOffset = _pageController.page ?? 0;
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // LAYER 1 — GEOMETRIC BACKGROUND
          Positioned.fill(
            child: CustomPaint(
              painter: GeometricPatternPainter(
                patternColor: AppColors.goldAccent,
                opacity: AppColors.isDark ? 0.05 : 0.12,
              ),
            ),
          ),

          // LAYER 2 — PAGE VIEW
          PageView(
            controller: _pageController,
            physics: const BouncingScrollPhysics(),
            onPageChanged: (i) => cubit.setPage(i),
            children: [
              WelcomePage(pageOffset: _pageOffset),
              LocationPage(pageOffset: _pageOffset),
              NotificationsPage(pageOffset: _pageOffset),
              ThemeSelectionPage(pageOffset: _pageOffset),
            ],
          ),

          // LAYER 3 — TOP BAR
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.only(left: 24.w, right: 24.w, top: 12.h),
                child: BlocBuilder<OnboardingCubit, OnboardingState>(
                  buildWhen: (previous, current) =>
                      previous.currentPage != current.currentPage ||
                      previous.selectedLanguage != current.selectedLanguage,
                  builder: (context, state) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // SKIP button
                        Visibility(
                          visible: state.currentPage < 3,
                          maintainSize: true,
                          maintainAnimation: true,
                          maintainState: true,
                          child: TextButton(
                            onPressed: () => cubit.skip(context),
                            style: TextButton.styleFrom(
                              foregroundColor: AppColors.onSurfaceVariantDim,
                              textStyle: AppTextStyles.labelSmall.copyWith(
                                fontSize: 13.sp,
                              ),
                            ),
                            child: Text(AppStrings.onboardingSkip),
                          ),
                        ),

                        // DOTS INDICATOR
                        SmoothPageIndicator(
                          controller: _pageController,
                          count: 4,
                          effect: ExpandingDotsEffect(
                            dotHeight: 7.h,
                            dotWidth: 7.w,
                            expansionFactor: 2.8,
                            spacing: 5.w,
                            activeDotColor: AppColors.goldAccent,
                            dotColor: AppColors.outline,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),

          // LAYER 4 — BOTTOM NAV BAR
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: BlocBuilder<OnboardingCubit, OnboardingState>(
              builder: (context, state) {
                return OnboardingNavBar(
                  currentPage: state.currentPage,
                  onNext: () {
                    if (state.currentPage < 3) {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      cubit.completeOnboarding(context);
                    }
                  },
                  onBack: () {
                    _pageController.previousPage(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
