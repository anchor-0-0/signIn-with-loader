import 'package:equatable/equatable.dart';

class UserSession extends Equatable {
  const UserSession({
    required this.userId,
    required this.username,
    required this.phone,
    required this.email,
  });

  final String userId;
  final String username;
  final String phone;
  final String email;

  @override
  List<Object?> get props => [userId, username, phone, email];
}
