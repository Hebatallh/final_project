// lib/shared/widgets/social_login_button.dart

import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class SocialLoginButton extends StatelessWidget {
  final String iconPath;
  final VoidCallback onTap;

  // 🔥 إضافات احترافية
  final double size;
  final Color? backgroundColor;
  final double elevation;
  final EdgeInsets padding;

  const SocialLoginButton({
    super.key,
    required this.iconPath,
    required this.onTap,
    this.size = 48,
    this.backgroundColor,
    this.elevation = 0.05,
    this.padding = const EdgeInsets.all(12),
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          width: size,
          height: size,
          padding: padding,
          decoration: BoxDecoration(
            color: backgroundColor ?? AppColors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: elevation),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Image.asset(iconPath, fit: BoxFit.contain),
        ),
      ),
    );
  }
}
