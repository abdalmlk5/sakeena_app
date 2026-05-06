import 'package:injectable/injectable.dart';
import 'package:sakeena_app/core/base/base_response.dart';
import '../repositories/auth_repository.dart';

@lazySingleton
class LogoutUseCase {
  final AuthRepository _repository;

  LogoutUseCase(this._repository);

  Future<BaseResponse<void>> call() {
    return _repository.logout();
  }
}
