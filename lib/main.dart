import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/config/di/di.dart';
import 'package:sakeena_app/config/routes/app_router.dart';
import 'package:sakeena_app/core/services/notification_service.dart';
import 'package:sakeena_app/core/utils/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz;

import 'core/theme/theme_cubit.dart';
import 'core/utils/app_keys.dart';
import 'core/utils/app_strings.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/bloc/auth_event.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Timezone
  tz.initializeTimeZones();

  // Initialize Core Services in parallel
  await Future.wait([
    EasyLocalization.ensureInitialized(),
    Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform),
    configureDependencies(),
  ]);

  // Services that depend on DI
  final SharedPreferences prefs = getIt<SharedPreferences>();

  // Determine initial locale
  final String? savedLang = prefs.getString(AppKeys.languageKey);
  final Locale initialLocale = savedLang != null
      ? Locale(savedLang)
      : const Locale('ar');

  // Run initializations but don't block the UI if they take time
  unawaited(ThemeCubit.I.init());
  unawaited(getIt<NotificationService>().initialize());

  // TODO: Temporary - Clear preferences to test onboarding
  // await prefs.remove(AppKeys.onboardingKey);

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      startLocale: initialLocale,
      useOnlyLangCode: true,
      child: const SakeenaApp(),
    ),
  );
}

class SakeenaApp extends StatelessWidget {
  const SakeenaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appRouter = getIt<AppRouter>();

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: ThemeCubit.I),
        BlocProvider(
          create: (context) =>
              getIt<AuthBloc>()..add(CheckAuthStatusRequested()),
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(390, 844),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeMode) {
              return MaterialApp.router(
                key: ValueKey(themeMode),
                onGenerateTitle: (context) => AppStrings.appName,
                debugShowCheckedModeBanner: false,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: themeMode,
                routerConfig: appRouter.router,
                locale: context.locale,
                supportedLocales: context.supportedLocales,
                localizationsDelegates: context.localizationDelegates,
              );
            },
          );
        },
      ),
    );
  }
}
