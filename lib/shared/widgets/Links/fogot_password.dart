import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_raduis.dart';
import '../../../../core/theme/text_styles.dart';

/// ==========================================================
/// Forgot Password Link
/// رابط "نسيت كلمة المرور" المستخدم في صفحة تسجيل الدخول.
/// يعتمد على نظام التصميم (OOP) للنص واللون ونصف قطر اللمس.
/// ==========================================================
class ForgotPassword extends StatelessWidget {
  final VoidCallback onTap;

  const ForgotPassword({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.instance.small, // نصف قطر لمسة متناسق مع النظام (12dp)
        child: Text(
          'Forgot password?',
          style: AppTextStyles.instance.bodySmall.copyWith(
            color: AppColors.white,
            fontWeight: FontWeight.w600,
            decoration: TextDecoration.underline, // يجعله يظهر كرابط
          ),
        ),
      ),
    );
  }
}