import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';

// استدعاء المكونات والـ Widgets الذكية التابعة لمنظومة الـ Atomic المستقرة
import 'package:finalproject/shared/widgets/inputs/molecules/app_text_field.dart';
import 'package:finalproject/shared/widgets/inputs/molecules/auth_password_field.dart';
import 'package:finalproject/shared/widgets/links/forgot_password.dart';

class AuthForm extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final VoidCallback onForgotPassword;

  const AuthForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.onForgotPassword,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ================= EMAIL =================
        Text(
          "Email",
          // تم تنظيف الـ copyWith اليدوي والاعتماد على الـ OOP النظيف الموحد
          style: AppTextStyles.instance.titleMedium.copyWith(color: AppColors.primary),
        ),

        AppSpacing.instance.verticalSM,

        AppTextField(
          hintText: "Enter your email",
          prefixIcon: Icons.email_outlined,
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
        ),

        AppSpacing.instance.verticalMD, // استبدال SizedBox(height: 20) بالـ Token المعتمد 16 أو 20 حسب الهوية

        // ================= PASSWORD =================
        Text(
          "Password",
          style: AppTextStyles.instance.titleMedium.copyWith(color: AppColors.primary),
        ),

        AppSpacing.instance.verticalSM,

        AuthPasswordField(
          hintText: "Enter your password",
          controller: passwordController,
        ),

        AppSpacing.instance.verticalForgotPasswordGap, // استبدال SizedBox(height: 14) بالفراغ المخصص بدقة لرابط التذكير

        // ================= FORGOT PASSWORD =================
      ForgotPassword(onTap: onForgotPassword,
      )
      ],
    );
  }
}