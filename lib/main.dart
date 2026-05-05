import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/config/di/di.dart';
import 'package:sakeena_app/config/routes/app_router.dart';
import 'package:sakeena_app/core/utils/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Dependency Injection
  configureDependencies();

  runApp(const SakeenaApp());
}

class SakeenaApp extends StatelessWidget {
  const SakeenaApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Access the router from DI
    final appRouter = getIt<AppRouter>();

    return ScreenUtilInit(
      designSize: const Size(390, 844), // Standard iPhone 13/14 size
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          title: 'Sakeena',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.darkTheme,
          routerConfig: appRouter.router,
          // Use Noto Serif for Arabic support and spiritual feel
          // The theme itself uses AppTextStyles which handles font selection
        );
      },
    );
  }
}
