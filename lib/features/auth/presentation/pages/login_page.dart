import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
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

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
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
                // Show success snackbar then navigate to home
                snackBars.showSuccess(context, AppStrings.loginSuccess);
                context.go(AppRoutes.home);
              } else if (state.status is ErrorState) {
                final failure = (state.status as ErrorState).failure;

                // Show error snackbar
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
                    // Login Card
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
                                AppStrings.login,
                                style: AppTextStyles.titleLargeWhite,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Center(
                              child: Text(
                                AppStrings.loginSubtitle,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.bodyMediumGrey,
                              ),
                            ),
                            SizedBox(height: 40.h),
                            // Email Field
                            AppTextFormField(
                              controller: _emailController,
                              labelText: AppStrings.email,
                              hintText: AppStrings.emailHint,
                              keyboardType: TextInputType.emailAddress,
                              prefixIcon: const Icon(Icons.email_outlined),
                              validator: AppValidations.validateEmail,
                            ),
                            SizedBox(height: 24.h),
                            // Password Field
                            AppTextFormField(
                              controller: _passwordController,
                              labelText: AppStrings.password,
                              hintText: AppStrings.passwordHint,
                              obscureText: true,
                              keyboardType: TextInputType.visiblePassword,
                              textInputAction: TextInputAction.done,
                              prefixIcon: const Icon(Icons.lock_outline),
                              validator: (value) => AppValidations.required(
                                value,
                                AppStrings.password,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            // Forgot Password Link
                            GestureDetector(
                              onTap: () =>
                                  context.push(AppRoutes.forgotPassword),
                              child: Text(
                                AppStrings.forgotPassword,
                                style: AppTextStyles.labelMediumGold,
                              ),
                            ),
                            SizedBox(height: 40.h),
                            // Login Action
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
                                        LoginRequested(
                                          email: _emailController.text.trim(),
                                          password: _passwordController.text,
                                        ),
                                      );
                                    }
                                  },
                                  child: Text(
                                    AppStrings.login,
                                    style: AppTextStyles.buttonDark,
                                  ),
                                );
                              },
                            ),
                            SizedBox(height: 32.h),
                            // Divider
                            Row(
                              children: [
                                Expanded(
                                  child: Divider(
                                    color: AppColors.outlineVariant,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 16.w,
                                  ),
                                  child: Text(
                                    AppStrings.or,
                                    style: AppTextStyles.labelMediumGrey,
                                  ),
                                ),
                                Expanded(
                                  child: Divider(
                                    color: AppColors.outlineVariant,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 32.h),
                            // Google Login Button
                            OutlinedButton(
                              onPressed: () {
                                context.read<AuthBloc>().add(
                                  GoogleSignInRequested(),
                                );
                              },
                              style: OutlinedButton.styleFrom(
                                backgroundColor: AppColors.surfaceLayer,
                                side: BorderSide.none,
                                minimumSize: Size(double.infinity, 56.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16.r),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    AppStrings.loginWithGoogle,
                                    style: AppTextStyles.buttonWhite,
                                  ),
                                  SizedBox(width: 12.w),
                                  SvgPicture.asset(
                                    AppIcons.googleIcon,
                                    width: 28.w,
                                    height: 28.h,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 32.h),
                    // Footer (Sign up)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          AppStrings.dontHaveAccount,
                          style: AppTextStyles.labelMediumGrey,
                        ),
                        GestureDetector(
                          onTap: () => context.push(AppRoutes.register),
                          child: Text(
                            AppStrings.signupNow,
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
