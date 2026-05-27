import '../../../../core/network/api_client.dart';
import '../models/auth_token_model.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<void> register(UserModel user);
  Future<AuthTokenModel> login(UserModel user);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;

  const AuthRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<void> register(UserModel user) async {
    await apiClient.post('/auth/register', body: user.toRegisterJson());
  }

  @override
  Future<AuthTokenModel> login(UserModel user) async {
    final response = await apiClient.post('/auth/login', body: user.toLoginJson());
    return AuthTokenModel.fromJson(response as Map<String, dynamic>);
  }
}
