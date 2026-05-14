import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'authtextfield.dart';

/// ==========================================================
/// Auth Form
/// نموذج موحد لحقول المصادقة الأساسية (بريد، كلمة مرور)
/// مبني على نظام التصميم (OOP)
/// ==========================================================
class AuthForm extends StatelessWidget {
  final bool isObscured;
  final VoidCallback onTogglePassword;
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final String? Function(String?)? emailValidator;
  final String? Function(String?)? passwordValidator;

  const AuthForm({
    super.key,
    required this.isObscured,
    required this.onTogglePassword,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    this.emailValidator,
    this.passwordValidator,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          AuthTextField(
            controller: emailController,
            hint: 'Email Address',
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validator: emailValidator,
          ),
          // استخدام مسافة من نظام التصميم
          AppSpacing.instance.verticalMD,
          AuthTextField(
            controller: passwordController,
            hint: 'Password',
            icon: Icons.lock_outline,
            isPassword: true,
            obscure: isObscured,
            onToggle: onTogglePassword,
            textInputAction: TextInputAction.done,
            validator: passwordValidator,
          ),
        ],
      ),
    );
  }
}