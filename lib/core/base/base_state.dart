import 'package:equatable/equatable.dart';
import '../error/failure.dart';

sealed class BaseState<T> extends Equatable {
  const BaseState();

  @override
  List<Object?> get props => [];
}

class InitialState<T> extends BaseState<T> {
  const InitialState();
}

class LoadingState<T> extends BaseState<T> {
  const LoadingState();
}

class SuccessState<T> extends BaseState<T> {
  final T data;
  const SuccessState(this.data);

  @override
  List<Object?> get props => [data];
}

class ErrorState<T> extends BaseState<T> {
  final Failure failure;
  const ErrorState(this.failure);

  @override
  List<Object?> get props => [failure];
}
