import 'package:flutter/material.dart';
import 'authtextfield.dart';

class AuthForm extends StatelessWidget {
  final bool isObscured;
  final VoidCallback onTogglePassword;
  // أضفنا الـ Controllers والـ FormKey للتحقق من البيانات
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
      key: formKey, // لتمكين الـ Validation لاحقاً
      child: Column(
        children: [
          AuthTextField(
            controller: emailController,
            hint: 'Email Address',
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next, // للانتقال التلقائي
            validator: emailValidator,
          ),

          SizedBox(height: 16),

          AuthTextField(
            controller: passwordController,
            hint: 'Password',
            icon: Icons.lock_outline,
            isPassword: true,
            obscure: isObscured,
            onToggle: onTogglePassword,
            textInputAction:
                TextInputAction.done, // لإغلاق الكيبورد عند الانتهاء
            validator: passwordValidator,
          ),
        ],
      ),
    );
  }
}
