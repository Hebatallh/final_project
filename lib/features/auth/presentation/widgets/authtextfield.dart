import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart';

class AuthTextField extends StatelessWidget {
  final String hint;
  final IconData icon;
  final bool isPassword;
  final bool obscure;
  final VoidCallback? onToggle;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  // 🔥 أضفنا هذه الأسطر لدعم نوع لوحة المفاتيح والأكشن
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  const AuthTextField({
    super.key,
    required this.hint,
    required this.icon,
    this.isPassword = false,
    this.obscure = false,
    this.onToggle,
    this.controller,
    this.validator,
    this.keyboardType, // 🔥 أضفها هنا
    this.textInputAction, // 🔥 أضفها هنا
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      validator: validator,

      // 🔥 تمرير المتغيرات للـ TextFormField الفعلي
      keyboardType: keyboardType,
      textInputAction: textInputAction,

      style: AppTextStyles.authInputText(),

      decoration: InputDecoration(
        hintText: hint,
        hintStyle: AppTextStyles.authHintText(),

        prefixIcon: Icon(icon, color: AppColors.icon),

        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  obscure ? Icons.visibility_off : Icons.visibility,
                  color: AppColors.icon,
                ),
                onPressed: onToggle,
              )
            : null,

        filled: true,
        fillColor: AppColors.inputFill,

        contentPadding: EdgeInsets.symmetric(
          vertical: AppSpacing.md,
          horizontal: AppSpacing.lg,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: AppColors.buttonGradientEnd),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: AppColors.primaryBlue),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
      ),
    );
  }
}
