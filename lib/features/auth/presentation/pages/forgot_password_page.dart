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
      ),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.status is SuccessState &&
              (state.status as SuccessState).data == null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(AppStrings.passwordResetEmailSent),
                backgroundColor: AppColors.success,
              ),
            );
            context.pop();
          } else if (state.status is ErrorState) {
            final failure = (state.status as ErrorState).failure;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(failure.message),
                backgroundColor: AppColors.error,
              ),
            );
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
                  decoration: const BoxDecoration(
                    color: AppColors.surfaceLayer,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.mark_email_unread_outlined,
                    color: AppColors.goldAccent,
                    size: 64,
                  ),
                ),
                SizedBox(height: 16.h),
                Text('Sakeena', style: AppTextStyles.displayLargeGoldSerif),
                SizedBox(height: 40.h),
                // Forgot Password Card
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 24.w),
                  padding: EdgeInsets.all(32.r),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainer,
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
                          hintText: 'example@email.com',
                          prefixIcon: const Icon(Icons.email_outlined),
                          keyboardType: TextInputType.emailAddress,
                          validator: AppValidations.validateEmail,
                        ),
                        SizedBox(height: 40.h),
                        // Reset Action
                        BlocBuilder<AuthBloc, AuthState>(
                          builder: (context, state) {
                            if (state.status is LoadingState) {
                              return const Center(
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
    );
  }
}
