import 'package:sign_in_louder/features/auth/data/models/user_session_model.dart';
import 'package:sign_in_louder/features/auth/data/services/fake_auth_service.dart';
import 'package:sign_in_louder/features/auth/domain/entities/user_session.dart';
import 'package:sign_in_louder/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._service);

  final FakeAuthService _service;

  @override
  Future<UserSession> signIn({
    required String username,
    required String password,
  }) async {
    final result = await _service.signIn(
      username: username,
      password: password,
    );
    return UserSessionModel.fromMap(result);
  }

  @override
  Future<void> signOut() {
    return _service.signOut();
  }
}
