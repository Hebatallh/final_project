import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_raduis.dart';

class SocialLoginButton extends StatelessWidget {
  final String iconPath; // ✅ مسار الصورة
  final VoidCallback onPressed;
  final double? iconSize;
  final Color? iconColor;
  final String? tooltip;

  const SocialLoginButton({
    super.key,
    required this.iconPath,
    required this.onPressed,
    this.iconSize = 28,
    this.iconColor,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Tooltip(
      message: tooltip ?? '',
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: AppRadius.smdRadius,
          border: Border.all(color: cs.outlineVariant, width: 1),
        ),
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            padding: EdgeInsets.zero,
            side: BorderSide.none,
            shape: RoundedRectangleBorder(borderRadius: AppRadius.smdRadius),
          ),
          child: ImageIcon(
            AssetImage(iconPath),
            size: iconSize,
          ),
        ),
      ),
    );
  }
}
