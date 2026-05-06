import 'package:injectable/injectable.dart';
import 'package:sakeena_app/core/base/base_response.dart';
import 'package:sakeena_app/features/auth/domain/entities/user_entity.dart';
import 'package:sakeena_app/features/auth/domain/repositories/auth_repository.dart';

@lazySingleton
class GetUserProfileUseCase {
  final AuthRepository _repository;

  GetUserProfileUseCase(this._repository);

  Future<BaseResponse<UserEntity?>> call(String uid) {
    return _repository.getUserProfile(uid);
  }
}
