import 'package:flutter/material.dart';
import 'package:sign_in_louder/core/theme/app_colors.dart';

class WaveHeader extends StatelessWidget {
  const WaveHeader({
    super.key,
    required this.title,
    required this.icon,
    this.height = 118,
  });

  final String title;
  final IconData icon;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _WaveClipper(),
      child: Container(
        height: height,
        width: double.infinity,
        color: AppColors.brand,
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
        child: SafeArea(
          bottom: false,
          child: Row(
            children: [
              const Spacer(),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 31,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.right,
              ),
              const SizedBox(width: 8),
              Icon(icon, color: Colors.white, size: 23),
            ],
          ),
        ),
      ),
    );
  }
}

class _WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 34);
    path.quadraticBezierTo(
      size.width * 0.18,
      size.height - 58,
      size.width * 0.44,
      size.height - 38,
    );
    path.quadraticBezierTo(
      size.width * 0.78,
      size.height - 12,
      size.width,
      size.height - 30,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
