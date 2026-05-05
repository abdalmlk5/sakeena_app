import 'package:dio/dio.dart';
import 'package:sakeena_app/core/base/base_response.dart';
import 'package:sakeena_app/core/error/failure.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';

class ErrorHandler {
  static Future<BaseResponse<T>> executeApiCall<T>(
    Future<T> Function() call,
  ) async {
    try {
      final result = await call();
      return SuccessBaseResponse(result);
    } catch (e) {
      return ErrorBaseResponse(_handle(e));
    }
  }

  static Failure _handle(dynamic error) {
    if (error is DioException) {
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
    } else {
      return ServerFailure(AppStrings.unknownError);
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
