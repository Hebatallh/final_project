import 'package:flutter/material.dart';
import '../molecules/app_text_field.dart';
import 'package:finalproject/core/theme/app_icon_styles.dart'; 

class AuthPasswordField extends StatefulWidget {
  final String hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  const AuthPasswordField({
    super.key,
    required this.hintText,
    this.controller,
    this.validator,
  });

  @override
  State<AuthPasswordField> createState() => _AuthPasswordFieldState();
}

class _AuthPasswordFieldState extends State<AuthPasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      hintText: widget.hintText,
      prefixIcon: Icons.lock_outlined, // استخدام الشكل النظيف المتناسق للأصل تماماً
      controller: widget.controller,
      validator: widget.validator,
      obscureText: _obscure,
      suffixIcon: IconButton(
        // تطبيق الـ OOP لأيقونة العين التفاعلية بمقاس 22 ولون رمادي غامق متناسق
        icon: AppIconStyle.instance.authVisibility(
          _obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        ),
        onPressed: () => setState(() => _obscure = !_obscure),
      ),
    );
  }
}