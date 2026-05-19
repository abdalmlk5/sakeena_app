import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:sakeena_app/config/di/di.dart';
import 'package:sakeena_app/core/cache/cache_helper.dart';
import 'package:sakeena_app/core/utils/app_keys.dart';
import 'package:sakeena_app/core/utils/app_routes.dart';
import 'package:sakeena_app/features/adhkar/domain/entities/dhikr.dart';
import 'package:sakeena_app/features/adhkar/presentation/cubit/adhkar_cubit.dart';
import 'package:sakeena_app/features/adhkar/presentation/pages/adhkar_details_page.dart';
import 'package:sakeena_app/features/quran/domain/entities/surah.dart';
import 'package:sakeena_app/features/quran/presentation/pages/surah_details_page.dart';
import 'package:sakeena_app/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:sakeena_app/features/auth/presentation/pages/login_page.dart';
import 'package:sakeena_app/features/auth/presentation/pages/register_page.dart';
import 'package:sakeena_app/features/main_layout/presentation/pages/main_layout_page.dart';
import 'package:sakeena_app/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:sakeena_app/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:sakeena_app/features/splash/presentation/cubit/splash_cubit.dart';
import 'package:sakeena_app/features/splash/presentation/screens/splash_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

@lazySingleton
class AppRouter {
  final CacheHelper _cacheHelper;
  final SharedPreferences _prefs;
  final OnboardingCubit _onboardingCubit; // 1. Add reference here

  AppRouter(
    this._cacheHelper,
    this._prefs,
    this._onboardingCubit,
  ); // 2. Inject it

  late final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    redirect: (context, state) async {
      final bool onboardingDone =
          _prefs.getBool(AppKeys.onboardingKey) ?? false;

      // 1. If at splash, let it handle its own navigation
      if (state.matchedLocation == AppRoutes.splash) {
        return null;
      }

      // 2. If onboarding not done and trying to access anything else, go to onboarding
      if (!onboardingDone && state.matchedLocation != AppRoutes.onboarding) {
        return AppRoutes.onboarding;
      }

      // If we are already on onboarding, don't redirect to it again
      if (!onboardingDone && state.matchedLocation == AppRoutes.onboarding) {
        return null;
      }

      // 3. Auth logic
      final String? isLoggedIn = await _cacheHelper.readData(
        key: AppKeys.isLoggedInKey,
      );
      final bool hasSession = isLoggedIn == 'true';

      final bool isAuthRoute =
          state.matchedLocation == AppRoutes.login ||
          state.matchedLocation == AppRoutes.register ||
          state.matchedLocation == AppRoutes.forgotPassword;

      if (onboardingDone) {
        if (!hasSession && !isAuthRoute) {
          return AppRoutes.login;
        }

        if (hasSession && isAuthRoute) {
          return AppRoutes.home;
        }
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        builder: (context, state) => BlocProvider(
          create: (_) => getIt<SplashCubit>()..initialize(),
          child: const SplashScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        name: 'onboarding',
        builder: (context, state) => BlocProvider.value(
          value: _onboardingCubit, // 3. Use the injected instance directly
          child: const OnboardingScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: AppRoutes.register,
        name: 'register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        name: 'forgotPassword',
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: AppRoutes.home,
        name: 'home',
        builder: (context, state) => const MainNavigationPage(),
      ),
      GoRoute(
        path: AppRoutes.adhkarDetails,
        name: 'adhkarDetails',
        builder: (context, state) {
          final category = state.extra as AdhkarCategory;
          return BlocProvider(
            create: (context) => AdhkarCubit()..loadAdhkar(category.id),
            child: AdhkarDetailsPage(categoryTitle: category.title),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.surahDetails,
        name: 'surahDetails',
        builder: (context, state) {
          final surah = state.extra as Surah;
          return SurahDetailsPage(surah: surah);
        },
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text('No route defined for ${state.uri.path}')),
    ),
  );
}
