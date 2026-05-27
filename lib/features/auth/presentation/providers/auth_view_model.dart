import 'package:flutter/material.dart';

import '../../../../core/utils/result.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/register_usecase.dart';

class AuthViewModel extends ChangeNotifier {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final LogoutUseCase logoutUseCase;

  bool _isLoading = false;
  String? _errorMessage;

  AuthViewModel({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.logoutUseCase,
  });

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    _setLoading(true);
    final result = await loginUseCase(email: email.trim(), password: password.trim());
    _setLoading(false);

    return result.when(
      success: (_) {
        _errorMessage = null;
        notifyListeners();
        return true;
      },
      error: (message) {
        _errorMessage = message;
        notifyListeners();
        return false;
      },
    );
  }

  Future<bool> register(String name, String email, String password) async {
    _setLoading(true);
    final result = await registerUseCase(
      UserEntity(name: name.trim(), email: email.trim(), password: password.trim()),
    );
    _setLoading(false);

    return result.when(
      success: (_) {
        _errorMessage = null;
        notifyListeners();
        return true;
      },
      error: (message) {
        _errorMessage = message;
        notifyListeners();
        return false;
      },
    );
  }

  Future<void> logout() async {
    await logoutUseCase();
  }
}
