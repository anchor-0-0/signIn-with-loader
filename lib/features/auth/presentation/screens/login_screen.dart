import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sign_in_louder/core/utils/responsive.dart';
import 'package:sign_in_louder/features/auth/presentation/providers/auth_notifier.dart';
import 'package:sign_in_louder/shared/widgets/app_text_field.dart';
import 'package:sign_in_louder/shared/widgets/centered_loading_overlay.dart';
import 'package:sign_in_louder/shared/widgets/primary_button.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _usernameController = TextEditingController(text: 'ShamsTest50');
  final _passwordController = TextEditingController(text: 'IxeKIc');
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    await ref
        .read(authNotifierProvider.notifier)
        .signIn(
          username: _usernameController.text.trim(),
          password: _passwordController.text.trim(),
        );

    if (!mounted) return;

    final authState = ref.read(authNotifierProvider);
    if (authState.session != null) {
      context.go('/home?tab=1&success=1');
      return;
    }

    if (authState.errorMessage != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(authState.errorMessage!)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: Responsive.maxBodyWidth(context),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(18, 22, 18, 12),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            'تسجيل الدخول',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFF38343B),
                              fontSize: 40,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Center(
                            child: Image.asset(
                              'assets/images/login.png',
                              width: 200,
                              height: 200,
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(height: 16),
                          AppTextField(
                            label: 'اسم المستخدم',
                            hint: 'ShamsTest50',
                            controller: _usernameController,
                            icon: Icons.person_outline,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'يرجى إدخال اسم المستخدم';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 12),
                          AppTextField(
                            label: 'ادخل الرمز',
                            hint: 'IxeKIc',
                            controller: _passwordController,
                            icon: Icons.key_outlined,
                            validator: (value) {
                              if (value == null || value.trim().length < 4) {
                                return 'الرمز يجب أن يكون 4 أحرف على الأقل';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 24),
                          PrimaryButton(
                            label: 'تسجيل دخول',
                            onPressed: _submit,
                          ),
                          const SizedBox(height: 18),
                          const Text(
                            'ليس لديك حساب؟ أنشىء حسابك الآن',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 19,
                              color: Color(0xFF44424B),
                            ),
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'المتابعة كزائر',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18,
                              color: Color(0xFF36333A),
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            CenteredLoadingOverlay(visible: authState.isLoading),
          ],
        ),
      ),
    );
  }
}
