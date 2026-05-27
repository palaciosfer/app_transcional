import '../../../../core/utils/result.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<Result<void>> register(UserEntity user);
  Future<Result<String>> login({required String email, required String password});
  Future<void> logout();
  Future<bool> isAuthenticated();
}
