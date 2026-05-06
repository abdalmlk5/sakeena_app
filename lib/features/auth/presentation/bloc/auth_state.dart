import 'package:equatable/equatable.dart';
import 'package:sakeena_app/core/base/base_state.dart';

import '../../domain/entities/user_entity.dart';

class AuthState extends Equatable {
  final BaseState<UserEntity?> status;

  const AuthState({this.status = const InitialState()});

  AuthState copyWith({BaseState<UserEntity?>? status}) {
    return AuthState(status: status ?? this.status);
  }

  @override
  List<Object?> get props => [status];
}
