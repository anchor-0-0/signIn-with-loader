import 'package:flutter/material.dart';
import 'package:sign_in_louder/core/theme/app_colors.dart';

Future<void> showSuccessDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    barrierDismissible: true,
    builder: (_) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 27,
                backgroundColor: const Color(0xFFE8D6EE),
                child: const Icon(
                  Icons.check,
                  color: AppColors.brand,
                  size: 34,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Success',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      );
    },
  );
}
