import '../../../../core/error/exceptions.dart';
import '../../../../core/utils/result.dart';
import '../../../../core/utils/token_storage.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasource/auth_remote_datasource.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final TokenStorage tokenStorage;

  const AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.tokenStorage,
  });

  @override
  Future<Result<void>> register(UserEntity user) async {
    try {
      await remoteDataSource.register(UserModel.fromEntity(user));
      return const Success(null);
    } on ServerException catch (exception) {
      return Error(exception.message);
    } catch (_) {
      return const Error('No se pudo registrar el usuario.');
    }
  }

  @override
  Future<Result<String>> login({required String email, required String password}) async {
    try {
      final tokenModel = await remoteDataSource.login(
        UserModel.login(email: email, password: password),
      );
      await tokenStorage.saveToken(tokenModel.token);
      return Success(tokenModel.token);
    } on ServerException catch (exception) {
      return Error(exception.message);
    } catch (_) {
      return const Error('No se pudo iniciar sesión.');
    }
  }

  @override
  Future<void> logout() => tokenStorage.deleteToken();

  @override
  Future<bool> isAuthenticated() => tokenStorage.hasToken();
}
