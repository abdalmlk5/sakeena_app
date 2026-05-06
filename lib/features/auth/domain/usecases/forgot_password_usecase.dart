import 'package:injectable/injectable.dart';
import 'package:sakeena_app/core/base/base_response.dart';
import 'package:sakeena_app/features/auth/domain/repositories/auth_repository.dart';

@lazySingleton
class ForgotPasswordUseCase {
  final AuthRepository _repository;

  ForgotPasswordUseCase(this._repository);

  Future<BaseResponse<void>> call(String email) {
    return _repository.sendPasswordResetEmail(email);
  }
}
