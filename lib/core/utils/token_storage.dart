import 'package:shared_preferences/shared_preferences.dart';

import 'app_constants.dart';

class TokenStorage {
  const TokenStorage();

  Future<void> saveToken(String token) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(AppConstants.tokenKey, token);
  }

  Future<String?> getToken() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getString(AppConstants.tokenKey);
  }

  Future<void> deleteToken() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(AppConstants.tokenKey);
  }

  Future<bool> hasToken() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }
}
