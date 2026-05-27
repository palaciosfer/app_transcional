import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.name,
    required super.email,
    required super.password,
  });

  const UserModel.login({
    required super.email,
    required super.password,
  }) : super.login();

  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      name: entity.name,
      email: entity.email,
      password: entity.password,
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      password: json['password']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toRegisterJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
    };
  }

  Map<String, dynamic> toLoginJson() {
    return {
      'email': email,
      'password': password,
    };
  }
}
