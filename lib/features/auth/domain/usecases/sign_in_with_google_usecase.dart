import 'package:injectable/injectable.dart';
import 'package:sakeena_app/core/base/base_response.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

@lazySingleton
class SignInWithGoogleUseCase {
  final AuthRepository _repository;

  SignInWithGoogleUseCase(this._repository);

  Future<BaseResponse<UserEntity>> call() async {
    return await _repository.signInWithGoogle();
  }
}
