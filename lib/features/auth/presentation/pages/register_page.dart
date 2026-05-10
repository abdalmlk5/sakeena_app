import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sakeena_app/core/base/base_state.dart';
import 'package:sakeena_app/core/utils/app_assets.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_routes.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';
import 'package:sakeena_app/core/validation/app_validations.dart';
import 'package:sakeena_app/core/widgets/app_text_form_field.dart';
import 'package:sakeena_app/core/widgets/geometric_pattern_painter.dart';
import 'package:sakeena_app/core/widgets/snack_bars.dart';

import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
          // LAYER 2 — CONTENT
          BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state.status is SuccessState) {
                snackBars.showSuccess(context, AppStrings.registerSuccess);
                context.go(AppRoutes.home);
              } else if (state.status is ErrorState) {
                final failure = (state.status as ErrorState).failure;
                snackBars.showError(context, failure.message);
              }
            },
            child: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 40.h),
                    // Top Logo
                    Image.asset(
                      AppImages.appImage,
                      width: 100.r,
                      height: 100.r,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(height: 16.h),
                    // App Logo Name
                    Text(
                      AppStrings.appName,
                      style: AppTextStyles.displayLargeGoldSerif,
                    ),
                    SizedBox(height: 40.h),
                    // Register Card
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 24.w),
                      padding: EdgeInsets.all(32.r),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainer.withValues(
                          alpha: 0.95,
                        ),
                        borderRadius: BorderRadius.circular(32.r),
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Text(
                                AppStrings.createAccount,
                                style: AppTextStyles.titleLargeWhite,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Center(
                              child: Text(
                                AppStrings.registerSubtitle,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.bodyMediumGrey,
                              ),
                            ),
                            SizedBox(height: 40.h),
                            // Name Field
                            AppTextFormField(
                              controller: _nameController,
                              labelText: AppStrings.fullName,
                              hintText: AppStrings.nameHint,
                              keyboardType: TextInputType.name,
                              prefixIcon: const Icon(Icons.person_outline),
                              validator: AppValidations.validateUserName,
                            ),
                            SizedBox(height: 20.h),
                            // Email Field
                            AppTextFormField(
                              controller: _emailController,
                              labelText: AppStrings.email,
                              hintText: AppStrings.emailHint,
                              keyboardType: TextInputType.emailAddress,
                              prefixIcon: const Icon(Icons.email_outlined),
                              validator: AppValidations.validateEmail,
                            ),
                            SizedBox(height: 20.h),
                            // Password Field
                            AppTextFormField(
                              controller: _passwordController,
                              labelText: AppStrings.password,
                              hintText: AppStrings.passwordHint,
                              obscureText: true,
                              keyboardType: TextInputType.visiblePassword,
                              textInputAction: TextInputAction.done,
                              prefixIcon: const Icon(Icons.lock_outline),
                              validator: AppValidations.validatePassword,
                            ),
                            SizedBox(height: 40.h),
                            // Register Action
                            BlocBuilder<AuthBloc, AuthState>(
                              builder: (context, state) {
                                if (state.status is LoadingState) {
                                  return Center(
                                    child: CircularProgressIndicator(
                                      color: AppColors.goldAccent,
                                    ),
                                  );
                                }
                                return ElevatedButton(
                                  onPressed: () {
                                    if (_formKey.currentState!.validate()) {
                                      context.read<AuthBloc>().add(
                                        RegisterRequested(
                                          email: _emailController.text.trim(),
                                          password: _passwordController.text,
                                          name: _nameController.text.trim(),
                                        ),
                                      );
                                    }
                                  },
                                  child: Text(
                                    AppStrings.register,
                                    style: AppTextStyles.buttonDark,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 32.h),
                    // Footer (Login link)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          AppStrings.alreadyHaveAccount,
                          style: AppTextStyles.labelMediumGrey,
                        ),
                        GestureDetector(
                          onTap: () => context.pop(),
                          child: Text(
                            AppStrings.login,
                            style: AppTextStyles.labelMediumGold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 40.h),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
