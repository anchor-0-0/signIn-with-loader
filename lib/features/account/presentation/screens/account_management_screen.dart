import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sign_in_louder/core/theme/app_colors.dart';
import 'package:sign_in_louder/core/utils/responsive.dart';
import 'package:sign_in_louder/features/auth/presentation/providers/auth_notifier.dart';
import 'package:sign_in_louder/shared/widgets/wave_header.dart';

class AccountManagementScreen extends ConsumerStatefulWidget {
  const AccountManagementScreen({super.key});

  @override
  ConsumerState<AccountManagementScreen> createState() =>
      _AccountManagementScreenState();
}

class _AccountManagementScreenState
    extends ConsumerState<AccountManagementScreen> {
  late final TextEditingController _usernameController;
  late final TextEditingController _phoneController;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final session = ref.read(authNotifierProvider).session;
    _usernameController = TextEditingController(
      text: session?.username ?? 'ShamsTest50',
    );
    _phoneController = TextEditingController(
      text: session?.phone ?? '968506905',
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    await Future<void>.delayed(const Duration(milliseconds: 1000));
    if (!mounted) return;
    setState(() => _saving = false);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('تم حفظ التغييرات')));
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F8F8),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: Responsive.maxBodyWidth(context),
              ),
              child: ListView(
                children: [
                  const WaveHeader(
                    title: 'الملف الشخصي',
                    icon: Icons.person_outline,
                  ),
                  const SizedBox(height: 20),
                  _FieldBlock(
                    label: 'اسم المستخدم',
                    icon: Icons.person_outline,
                    controller: _usernameController,
                  ),
                  const SizedBox(height: 14),
                  _FieldBlock(
                    label: 'رقم الهاتف',
                    icon: Icons.phone_outlined,
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 220),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: ElevatedButton(
                      onPressed: _saving ? null : _save,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.brand,
                        minimumSize: const Size(double.infinity, 54),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      child: const Text(
                        'حفظ التغييرات',
                        style: TextStyle(color: Colors.white, fontSize: 28),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => context.go('/home?tab=3'),
                    child: const Text(
                      'تراجع',
                      style: TextStyle(
                        color: Color(0xFF3A2D3C),
                        fontSize: 24,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  if (_saving)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 18),
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 3,
                            color: AppColors.brand,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FieldBlock extends StatelessWidget {
  const _FieldBlock({
    required this.label,
    required this.icon,
    required this.controller,
    this.keyboardType,
  });

  final String label;
  final IconData icon;
  final TextEditingController controller;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(label, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 6),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFA9D8F0),
              borderRadius: BorderRadius.circular(6),
            ),
            child: TextField(
              controller: controller,
              keyboardType: keyboardType,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 32, color: Color(0xFF1E1D1F)),
              decoration: InputDecoration(
                border: InputBorder.none,
                prefixIcon: const Icon(
                  Icons.edit_outlined,
                  color: Color(0xFF87A3B9),
                  size: 30,
                ),
                suffixIcon: Icon(
                  icon,
                  color: const Color(0xFF87A3B9),
                  size: 34,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
