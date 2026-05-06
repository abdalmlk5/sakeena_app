import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:sakeena_app/core/cache/cache_helper.dart';
import 'package:sakeena_app/core/utils/app_keys.dart';
import 'package:sakeena_app/core/utils/app_routes.dart';
import 'package:sakeena_app/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:sakeena_app/features/auth/presentation/pages/login_page.dart';
import 'package:sakeena_app/features/auth/presentation/pages/register_page.dart';
import 'package:sakeena_app/features/home/presentation/pages/home_page.dart';

@lazySingleton
class AppRouter {
  final CacheHelper _cacheHelper;

  AppRouter(this._cacheHelper);

  late final GoRouter router = GoRouter(
    initialLocation: AppRoutes.home,
    debugLogDiagnostics: true,
    redirect: (context, state) async {
      final String? isLoggedIn = await _cacheHelper.readData(
        key: AppKeys.isLoggedInKey,
      );
      final bool hasSession = isLoggedIn == 'true';

      final bool isAuthRoute =
          state.matchedLocation == AppRoutes.login ||
          state.matchedLocation == AppRoutes.register ||
          state.matchedLocation == AppRoutes.forgotPassword;

      // 1. If not logged in and not on an auth route, force login
      if (!hasSession && !isAuthRoute) {
        return AppRoutes.login;
      }

      // 2. If logged in and trying to access auth routes, redirect to home
      if (hasSession && isAuthRoute) {
        return AppRoutes.home;
      }

      // 3. No redirection needed
      return null;
    },
    routes: [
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
        builder: (context, state) => const HomePage(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text('No route defined for ${state.uri.path}')),
    ),
  );
}
