import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sign_in_louder/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:sign_in_louder/features/auth/data/services/fake_auth_service.dart';
import 'package:sign_in_louder/features/auth/domain/entities/user_session.dart';
import 'package:sign_in_louder/features/auth/domain/repositories/auth_repository.dart';
import 'package:sign_in_louder/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:sign_in_louder/features/auth/domain/usecases/sign_out_usecase.dart';

class AuthState {
  const AuthState({this.session, this.isLoading = false, this.errorMessage});

  final UserSession? session;
  final bool isLoading;
  final String? errorMessage;

  AuthState copyWith({
    UserSession? session,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AuthState(
      session: session ?? this.session,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

final authServiceProvider = Provider<FakeAuthService>(
  (ref) => FakeAuthService(),
);

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final service = ref.watch(authServiceProvider);
  return AuthRepositoryImpl(service);
});

final signInUseCaseProvider = Provider<SignInUseCase>((ref) {
  return SignInUseCase(ref.watch(authRepositoryProvider));
});

final signOutUseCaseProvider = Provider<SignOutUseCase>((ref) {
  return SignOutUseCase(ref.watch(authRepositoryProvider));
});

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() => const AuthState();

  Future<void> signIn({
    required String username,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final user = await ref.read(signInUseCaseProvider)(
        username: username,
        password: password,
      );
      state = state.copyWith(session: user, isLoading: false, clearError: true);
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: error.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  Future<void> signOut() async {
    state = state.copyWith(isLoading: true, clearError: true);
    await ref.read(signOutUseCaseProvider)();
    state = const AuthState();
  }
}

final authNotifierProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);
