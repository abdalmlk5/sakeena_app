import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sakeena_app/core/base/base_state.dart';
import 'package:sakeena_app/core/utils/app_routes.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/core/widgets/snack_bars.dart';
import 'package:sakeena_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:sakeena_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:sakeena_app/features/auth/presentation/bloc/auth_state.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/utils/app_text_styles.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.status is SuccessState &&
            (state.status as SuccessState).data == null) {
          // Logout success: show snackbar and navigate to login
          snackBars.showSuccess(context, AppStrings.logoutSuccess);
          context.go(AppRoutes.login);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(AppStrings.home),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () {
                context.read<AuthBloc>().add(LogoutRequested());
              },
            ),
          ],
        ),
        body: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state.status is SuccessState) {
              final user = (state.status as SuccessState).data;
              final isArabic = context.locale.languageCode == 'ar';
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${AppStrings.welcomeMessage}, ${user?.name ?? AppStrings.userFallback}',
                      style: AppTextStyles.headlineUI,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      user?.email ?? '',
                      style: AppTextStyles.bodyMediumGrey,
                    ),
                    const SizedBox(height: 16),
                    // Some random test strings
                    Text(AppStrings.login),
                    Text(AppStrings.register),
                    Text(AppStrings.fullName),
                    Text(AppStrings.emailHint),
                    const SizedBox(height: 16),
                    // Language switch for testing
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: SwitchListTile(
                        title: Text(isArabic ? 'العربية' : 'English'),
                        value: isArabic,
                        onChanged: (v) async {
                          final newLocale = v ? const Locale('ar') : const Locale('en');
                          await context.setLocale(newLocale);
                        },
                      ),
                    ),
                  ],
                ),
              );
            }
            return Center(child: Text(AppStrings.welcomeMessage));
          },
        ),
      ),
    );
  }
}
