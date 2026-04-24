import 'package:sign_in_louder/features/auth/domain/entities/user_session.dart';

abstract class AuthRepository {
  Future<UserSession> signIn({
    required String username,
    required String password,
  });
  Future<void> signOut();
}
