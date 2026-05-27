import '../../../../core/utils/result.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;

  const RegisterUseCase({required this.repository});

  Future<Result<void>> call(UserEntity user) {
    return repository.register(user);
  }
}
