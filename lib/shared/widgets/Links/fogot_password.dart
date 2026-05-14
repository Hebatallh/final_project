import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';

/// ==========================================================
/// Forgot Password Link
/// رابط "نسيت كلمة المرور" بتصميم موحد بدون تأثير خلفي.
/// مطابق لشكل روابط AuthFooter (OOP).
/// ==========================================================
class ForgotPassword extends StatelessWidget {
  final VoidCallback onTap;

  const ForgotPassword({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: Text(
            'Forgot password?',
            style: AppTextStyles.instance.bodySmall.copyWith(
              color: AppColors.primaryBlue,
              fontWeight: FontWeight.w600,
              // decoration: TextDecoration.underline,
            ),
          ),
        ),
      ),
    );
  }
}