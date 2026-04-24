import 'package:sign_in_louder/features/auth/domain/entities/user_session.dart';
import 'package:sign_in_louder/features/auth/domain/repositories/auth_repository.dart';

class SignInUseCase {
  const SignInUseCase(this._repository);

  final AuthRepository _repository;

  Future<UserSession> call({
    required String username,
    required String password,
  }) {
    return _repository.signIn(username: username, password: password);
  }
}
