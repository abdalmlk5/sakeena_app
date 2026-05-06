import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:sakeena_app/core/base/base_state.dart';
import 'package:sakeena_app/core/error/failure.dart';

import '../../../../core/base/base_response.dart';
import '../../domain/usecases/forgot_password_usecase.dart';
import '../../domain/usecases/get_current_user_usecase.dart';
import '../../domain/usecases/get_user_profile_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/sign_in_with_google_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final LogoutUseCase _logoutUseCase;
  final GetCurrentUserUseCase _getCurrentUserUseCase;
  final GetUserProfileUseCase _getUserProfileUseCase;
  final ForgotPasswordUseCase _forgotPasswordUseCase;
  final SignInWithGoogleUseCase _signInWithGoogleUseCase;

  AuthBloc(
    this._loginUseCase,
    this._registerUseCase,
    this._logoutUseCase,
    this._getCurrentUserUseCase,
    this._getUserProfileUseCase,
    this._forgotPasswordUseCase,
    this._signInWithGoogleUseCase,
  ) : super(const AuthState()) {
    on<LoginRequested>(_onLoginRequested);
    on<RegisterRequested>(_onRegisterRequested);
    on<LogoutRequested>(_onLogoutRequested);
    on<GoogleSignInRequested>(_onGoogleSignInRequested);
    on<CheckAuthStatusRequested>(_onCheckAuthStatusRequested);
    on<ForgotPasswordRequested>(_onForgotPasswordRequested);
  }

  Future<void> _onCheckAuthStatusRequested(
    CheckAuthStatusRequested event,
    Emitter<AuthState> emit,
  ) async {
    final user = _getCurrentUserUseCase();
    if (user != null) {
      emit(state.copyWith(status: const LoadingState()));
      final profileResult = await _getUserProfileUseCase(user.id);

      await profileResult.when(
        success: (profile) async {
          emit(state.copyWith(status: SuccessState(profile ?? user)));
        },
        error: (failure) async {
          emit(state.copyWith(status: SuccessState(user)));
        },
      );
    } else {
      emit(state.copyWith(status: const InitialState()));
    }
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: const LoadingState()));
    final result = await _loginUseCase(
      email: event.email,
      password: event.password,
    );

    await result.when(
      success: (user) async {
        final profileResult = await _getUserProfileUseCase(user.id);
        await profileResult.when(
          success: (profile) async {
            emit(state.copyWith(status: SuccessState(profile ?? user)));
          },
          error: (failure) async {
            emit(state.copyWith(status: SuccessState(user)));
          },
        );
      },
      error: (failure) async {
        emit(state.copyWith(status: ErrorState(failure)));
      },
    );
  }

  Future<void> _onRegisterRequested(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: const LoadingState()));
    final result = await _registerUseCase(
      name: event.name,
      email: event.email,
      password: event.password,
    );

    await result.when(
      success: (user) async {
        emit(state.copyWith(status: SuccessState(user)));
      },
      error: (failure) async {
        emit(state.copyWith(status: ErrorState(failure)));
      },
    );
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: const LoadingState()));
    final result = await _logoutUseCase();

    await result.when(
      success: (_) async {
        emit(state.copyWith(status: const SuccessState(null)));
      },
      error: (failure) async {
        emit(state.copyWith(status: ErrorState(failure)));
      },
    );
  }

  Future<void> _onForgotPasswordRequested(
    ForgotPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: const LoadingState()));
    final result = await _forgotPasswordUseCase(event.email);

    await result.when(
      success: (_) async {
        emit(state.copyWith(status: const SuccessState(null)));
      },
      error: (failure) async {
        emit(state.copyWith(status: ErrorState(failure)));
      },
    );
  }

  Future<void> _onGoogleSignInRequested(
    GoogleSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: const LoadingState()));
    final result = await _signInWithGoogleUseCase();

    await result.when(
      success: (user) async {
        final profileResult = await _getUserProfileUseCase(user.id);
        await profileResult.when(
          success: (profile) async {
            emit(state.copyWith(status: SuccessState(profile ?? user)));
          },
          error: (failure) async {
            emit(state.copyWith(status: SuccessState(user)));
          },
        );
      },
      error: (failure) async {
        emit(state.copyWith(status: ErrorState(failure)));
      },
    );
  }
}

extension BaseResponseExt<T> on BaseResponse<T> {
  Future<void> when({
    required Future<void> Function(T data) success,
    required Future<void> Function(Failure failure) error,
  }) async {
    switch (this) {
      case SuccessBaseResponse<T> s:
        await success(s.data);
      case ErrorBaseResponse<T> e:
        await error(e.failure);
    }
  }
}
