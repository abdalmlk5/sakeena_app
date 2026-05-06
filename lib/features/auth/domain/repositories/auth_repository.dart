import 'package:sakeena_app/core/base/base_response.dart';

import '../entities/user_entity.dart';

abstract interface class AuthRepository {
  Future<BaseResponse<UserEntity>> login({
    required String email,
    required String password,
  });

  Future<BaseResponse<UserEntity>> register({
    required String name,
    required String email,
    required String password,
  });

  Future<BaseResponse<UserEntity>> signInWithGoogle();

  Future<BaseResponse<void>> logout();

  UserEntity? getCurrentUser();

  Future<BaseResponse<UserEntity?>> getUserProfile(String uid);

  Future<BaseResponse<void>> sendPasswordResetEmail(String email);
}
