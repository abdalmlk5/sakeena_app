import '../error/failure.dart';

sealed class BaseResponse<T> {
  const BaseResponse();
}

class SuccessBaseResponse<T> extends BaseResponse<T> {
  final T data;
  const SuccessBaseResponse(this.data);
}

class ErrorBaseResponse<T> extends BaseResponse<T> {
  final Failure failure;
  const ErrorBaseResponse(this.failure);
}
