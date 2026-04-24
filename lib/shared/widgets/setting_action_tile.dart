import 'package:flutter/material.dart';
import 'package:sign_in_louder/core/theme/app_colors.dart';

class SettingActionTile extends StatelessWidget {
  const SettingActionTile({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        onTap: onTap,
        title: Text(title, textAlign: TextAlign.right),
        leading: Icon(icon, color: AppColors.brand),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
      ),
    );
  }
}
