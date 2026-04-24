import 'package:sign_in_louder/features/auth/domain/entities/user_session.dart';

class UserSessionModel extends UserSession {
  const UserSessionModel({
    required super.userId,
    required super.username,
    required super.phone,
    required super.email,
  });

  factory UserSessionModel.fromMap(Map<String, dynamic> map) {
    return UserSessionModel(
      userId: map['userId'] as String,
      username: map['username'] as String,
      phone: map['phone'] as String,
      email: map['email'] as String,
    );
  }
}
