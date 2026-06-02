import 'package:flutter/material.dart';
import '../input_decoration_atom.dart'; // تأكدي من صحة المسار النسبي لديكِ
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_icon_styles.dart'; // استدعاء ستايل الأيقونات

class AppTextField extends StatelessWidget {
  final String hintText;
  final IconData prefixIcon;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final Widget? suffixIcon;
  final bool obscureText;

  const AppTextField({
    super.key,
    required this.hintText,
    required this.prefixIcon,
    this.controller,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.suffixIcon,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      obscureText: obscureText,
      style: AppTextStyles.instance.inputText,
      cursorColor: AppColors.primary,

      decoration: InputDecorationAtom.build(
        hintText: hintText,
        // تطبيق الـ OOP واستدعاء مقاس 22 ولون الهوية للأيقونة الأمامية من الكلاس المركزي
        prefixIcon: AppIconStyle.instance.authPrefix(prefixIcon),
        suffixIcon: suffixIcon,
      ),
    );
  }
}