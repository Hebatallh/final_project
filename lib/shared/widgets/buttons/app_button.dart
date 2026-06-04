import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/text_styles.dart';

class AppButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final bool isLoading;
  final bool isDisabled;
  final VoidCallback? onTap;

  const AppButton({
    super.key,
    required this.text,
    this.icon,
    this.isLoading = false,
    this.isDisabled = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final interactive = !isDisabled && !isLoading && onTap != null;
    return SizedBox(
      width: double.infinity,
      height: 64,
      child: ElevatedButton(
        onPressed: interactive ? onTap : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: interactive ? cs.primary : cs.outlineVariant,
          foregroundColor: cs.onPrimary,
          disabledBackgroundColor: cs.outlineVariant,
          disabledForegroundColor: cs.onPrimary.withValues(alpha: 0.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
        child: isLoading
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: cs.onPrimary,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(text, style: AppTextStyles.instance.titleLarge.copyWith(color: cs.onPrimary)),
                  if (icon != null) ...[
                    SizedBox(width: 10),
                    Icon(icon, size: 24),
                  ],
                ],
              ),
      ),
    );
  }
}