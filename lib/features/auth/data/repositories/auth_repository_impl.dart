import 'package:injectable/injectable.dart';
import 'package:sakeena_app/core/base/base_response.dart';
import 'package:sakeena_app/core/cache/cache_helper.dart';
import 'package:sakeena_app/core/error/error_handler.dart';
import 'package:sakeena_app/core/utils/app_keys.dart';
import 'package:sakeena_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:sakeena_app/features/auth/data/models/user_model.dart';
import 'package:sakeena_app/features/auth/domain/entities/user_entity.dart';
import 'package:sakeena_app/features/auth/domain/repositories/auth_repository.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final CacheHelper _cacheHelper;

  AuthRepositoryImpl(this._remoteDataSource, this._cacheHelper);

  @override
  Future<BaseResponse<UserEntity>> login({
    required String email,
    required String password,
  }) async {
    return ErrorHandler.execute(() async {
      final credential = await _remoteDataSource.login(email, password);
      final user = UserModel.fromFirebaseUser(credential.user!);
      await _cacheHelper.writeData(key: AppKeys.isLoggedInKey, value: 'true');
      return user;
    });
  }

  @override
  Future<BaseResponse<UserEntity>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    return ErrorHandler.execute(() async {
      final credential = await _remoteDataSource.register(email, password);
      await credential.user?.updateDisplayName(name);

      final userModel = UserModel.fromFirebaseUser(credential.user!);
      // Save user profile to Firestore
      await _remoteDataSource.saveUserProfile(userModel);
      await _cacheHelper.writeData(key: AppKeys.isLoggedInKey, value: 'true');

      return userModel;
    });
  }

  @override
  Future<BaseResponse<UserEntity>> signInWithGoogle() async {
    return ErrorHandler.execute(() async {
      final credential = await _remoteDataSource.signInWithGoogle();
      final userModel = UserModel.fromFirebaseUser(credential.user!);

      // Check if user already has a profile in Firestore, if not create one
      final profile = await _remoteDataSource.getUserProfile(userModel.id);
      if (profile == null) {
        await _remoteDataSource.saveUserProfile(userModel);
      }

      await _cacheHelper.writeData(key: AppKeys.isLoggedInKey, value: 'true');
      return userModel;
    });
  }

  @override
  Future<BaseResponse<void>> logout() async {
    return ErrorHandler.execute(() async {
      await _remoteDataSource.logout();
      await _cacheHelper.deleteData(key: AppKeys.isLoggedInKey);
    });
  }

  @override
  UserEntity? getCurrentUser() {
    final user = _remoteDataSource.getCurrentUser();
    return user != null ? UserModel.fromFirebaseUser(user) : null;
  }

  @override
  Future<BaseResponse<UserEntity?>> getUserProfile(String uid) async {
    return ErrorHandler.execute(() => _remoteDataSource.getUserProfile(uid));
  }

  @override
  Future<BaseResponse<void>> sendPasswordResetEmail(String email) async {
    return ErrorHandler.execute(
      () => _remoteDataSource.sendPasswordResetEmail(email),
    );
  }
}
