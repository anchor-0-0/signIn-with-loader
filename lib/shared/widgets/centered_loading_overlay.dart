import 'package:flutter/material.dart';
import 'package:sign_in_louder/core/theme/app_colors.dart';

class CenteredLoadingOverlay extends StatelessWidget {
  const CenteredLoadingOverlay({super.key, required this.visible});

  final bool visible;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !visible,
      child: AnimatedOpacity(
        opacity: visible ? 1 : 0,
        duration: const Duration(milliseconds: 180),
        child: Container(
          color: Colors.black26,
          alignment: Alignment.center,
          child: Container(
            width: 110,
            height: 160,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            alignment: Alignment.center,
            child: const SizedBox(
              width: 42,
              height: 42,
              child: CircularProgressIndicator(
                strokeWidth: 4,
                color: AppColors.brand,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
