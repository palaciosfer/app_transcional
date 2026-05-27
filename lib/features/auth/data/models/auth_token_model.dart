class AuthTokenModel {
  final String token;

  const AuthTokenModel({required this.token});

  const AuthTokenModel.empty() : token = '';

  factory AuthTokenModel.fromJson(Map<String, dynamic> json) {
    return AuthTokenModel(token: json['token']?.toString() ?? '');
  }
}
