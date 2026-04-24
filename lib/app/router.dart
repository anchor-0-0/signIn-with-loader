import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sign_in_louder/features/account/presentation/screens/account_management_screen.dart';
import 'package:sign_in_louder/features/auth/presentation/providers/auth_notifier.dart';
import 'package:sign_in_louder/features/auth/presentation/screens/login_screen.dart';
import 'package:sign_in_louder/features/home/presentation/screens/home_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authNotifierProvider);

  return GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        pageBuilder: (context, state) => _buildSlidePage(
          state: state,
          child: const LoginScreen(),
          beginOffset: const Offset(-0.08, 0),
        ),
      ),
      GoRoute(
        path: '/home',
        pageBuilder: (context, state) => _buildSlidePage(
          state: state,
          child: HomeScreen(
            initialTabIndex:
                int.tryParse(state.uri.queryParameters['tab'] ?? '1') ?? 1,
            showSuccessDialog: state.uri.queryParameters['success'] == '1',
          ),
          beginOffset: const Offset(0.08, 0),
        ),
      ),
      GoRoute(
        path: '/account',
        pageBuilder: (context, state) => _buildSlidePage(
          state: state,
          child: const AccountManagementScreen(),
          beginOffset: const Offset(0, 0.08),
        ),
      ),
    ],
    redirect: (context, state) {
      final signedIn = authState.session != null;
      final atLogin = state.matchedLocation == '/login';

      if (!signedIn && !atLogin) {
        return '/login';
      }
      if (signedIn && atLogin) {
        return '/home';
      }
      return null;
    },
  );
});

CustomTransitionPage<void> _buildSlidePage({
  required GoRouterState state,
  required Widget child,
  required Offset beginOffset,
}) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 380),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curve = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      return FadeTransition(
        opacity: curve,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: beginOffset,
            end: Offset.zero,
          ).animate(curve),
          child: child,
        ),
      );
    },
  );
}
