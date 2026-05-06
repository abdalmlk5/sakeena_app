import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:sakeena_app/core/base/base_response.dart';
import 'package:sakeena_app/core/error/failure.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';

class ErrorHandler {
  static Future<BaseResponse<T>> execute<T>(Future<T> Function() call) async {
    try {
      final result = await call();
      return SuccessBaseResponse(result);
    } catch (e) {
      // Log error for debugging
      if (kDebugMode) {
        print('ErrorHandler caught error of type ${e.runtimeType}: $e');
      }
      return ErrorBaseResponse(_handle(e));
    }
  }

  static Failure _handle(dynamic error) {
    if (error is FirebaseAuthException) {
      return _handleFirebaseError(error);
    } else if (error is FirebaseException) {
      return ServerFailure(error.message ?? AppStrings.unknownError);
    } else if (error is DioException) {
      return _handleDioError(error);
    } else {
      // If it's a generic error, try to show its message instead of "Unknown Error"
      final message = error.toString();
      return ServerFailure(
        message.isNotEmpty ? message : AppStrings.unknownError,
      );
    }
  }

  static Failure _handleFirebaseError(FirebaseAuthException error) {
    switch (error.code) {
      case 'user-not-found':
        return AuthFailure(AppStrings.userNotFound);
      case 'wrong-password':
        return AuthFailure(AppStrings.wrongPassword);
      case 'email-already-in-use':
        return AuthFailure(AppStrings.emailAlreadyInUse);
      case 'invalid-email':
        return AuthFailure(AppStrings.invalidEmail);
      case 'weak-password':
        return AuthFailure(AppStrings.weakPassword);
      case 'network-request-failed':
        return NetworkFailure(AppStrings.noInternetConnection);
      default:
        return AuthFailure(error.message ?? AppStrings.defaultError);
    }
  }

  static Failure _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return NetworkFailure(AppStrings.connectionTimeout);
      case DioExceptionType.sendTimeout:
        return NetworkFailure(AppStrings.sendTimeout);
      case DioExceptionType.receiveTimeout:
        return NetworkFailure(AppStrings.receiveTimeout);
      case DioExceptionType.badResponse:
        return _handleBadResponse(error.response);
      case DioExceptionType.cancel:
        return ServerFailure(AppStrings.requestCancelled);
      case DioExceptionType.connectionError:
        return NetworkFailure(AppStrings.noInternetConnection);
      case DioExceptionType.unknown:
        return ServerFailure(AppStrings.unexpectedError);
      default:
        return ServerFailure(AppStrings.defaultErrorTryAgain);
    }
  }

  static Failure _handleBadResponse(Response? response) {
    if (response == null) {
      return ServerFailure(AppStrings.unexpectedErrorTryAgain);
    }

    final dynamic data = response.data;
    String? serverMessage;

    if (data is Map<String, dynamic>) {
      serverMessage = data['message'] ?? data['error'];
    }

    final message = serverMessage != null
        ? _mapErrorMessage(serverMessage)
        : _getMessageFromCode(response.statusCode);

    switch (response.statusCode) {
      case 401:
      case 403:
        return AuthFailure(message);
      case 400:
      case 404:
      case 500:
      default:
        return ServerFailure(message);
    }
  }

  static String _getMessageFromCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return AppStrings.invalidRequest;
      case 401:
        return AppStrings.authFailed;
      case 403:
        return AppStrings.forbidden;
      case 404:
        return AppStrings.notFound;
      case 500:
        return AppStrings.serverError;
      default:
        return AppStrings.defaultError;
    }
  }

  static String _mapErrorMessage(String message) {
    final lowerMessage = message.toLowerCase();

    if (lowerMessage.contains('user already exists')) {
      return AppStrings.userAlreadyExists;
    }
    if (lowerMessage.contains('gender') &&
        lowerMessage.contains('must be one of')) {
      return AppStrings.invalidGender;
    }
    if (lowerMessage.contains('invalid phone number format')) {
      return AppStrings.invalidPhoneFormat;
    }

    return message;
  }
}
