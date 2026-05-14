import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/text_styles.dart';

/// ==========================================================
/// Auth Footer
/// تذييل صفحات المصادقة: نص + رابط إجراء بدون أي تأثير خلفي.
/// مبني على نظام التصميم (OOP)
/// ==========================================================
class AuthFooter extends StatelessWidget {
  final String text;
  final String actionText;
  final VoidCallback onTap;

  const AuthFooter({
    super.key,
    required this.text,
    required this.actionText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$text ',
          style: AppTextStyles.instance.bodySmall.copyWith(
            color: AppColors.darkText,
          ),
        ),
        GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Text(
            actionText,
            style: AppTextStyles.instance.labelLarge.copyWith(
              color: AppColors.primaryBlue,
              fontWeight: FontWeight.bold,
              // decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}