import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sakeena_app/core/base/base_state.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';
import 'package:sakeena_app/core/validation/app_validations.dart';
import 'package:sakeena_app/core/widgets/app_text_form_field.dart';
import 'package:sakeena_app/core/widgets/geometric_pattern_painter.dart';

import '../../../../core/widgets/snack_bars.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => context.pop(),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      extendBodyBehindAppBar: true,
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
              if (state.status is SuccessState &&
                  (state.status as SuccessState).data == null) {
                snackBars.showSuccess(
                  context,
                  AppStrings.passwordResetEmailSent,
                );
                context.pop();
              } else if (state.status is ErrorState) {
                final failure = (state.status as ErrorState).failure;
                snackBars.showError(context, failure.message);
              }
            },
            child: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 20.h),
                    // Top Icon
                    Container(
                      padding: EdgeInsets.all(16.r),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceLayer.withValues(alpha: 0.95),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.lock_reset_rounded,
                        color: AppColors.goldAccent,
                        size: 32,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      AppStrings.appName,
                      style: AppTextStyles.displayLargeGoldSerif,
                    ),
                    SizedBox(height: 40.h),
                    // Forgot Password Card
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
                                AppStrings.resetPassword,
                                style: AppTextStyles.titleLargeWhite,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Center(
                              child: Text(
                                AppStrings.forgotPasswordSubtitle,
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
                              textInputAction: TextInputAction.done,
                              prefixIcon: const Icon(Icons.email_outlined),
                              validator: AppValidations.validateEmail,
                            ),
                            SizedBox(height: 40.h),
                            // Reset Action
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
                                        ForgotPasswordRequested(
                                          email: _emailController.text.trim(),
                                        ),
                                      );
                                    }
                                  },
                                  child: Text(
                                    AppStrings.resetPassword,
                                    style: AppTextStyles.buttonDark,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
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
