// import 'package:flutter/material.dart';
// import 'package:finalproject/core/theme/app_spacing.dart';
// import 'authtextfield.dart';

// /// ==========================================================
// /// Auth Form
// /// نموذج موحد لحقول المصادقة الأساسية (بريد، كلمة مرور)
// /// مبني على نظام التصميم (OOP)
// /// ==========================================================
// class AuthForm extends StatelessWidget {
//   final bool isObscured;
//   final VoidCallback onTogglePassword;
//   final GlobalKey<FormState> formKey;
//   final TextEditingController emailController;
//   final TextEditingController passwordController;
//   final String? Function(String?)? emailValidator;
//   final String? Function(String?)? passwordValidator;

//   const AuthForm({
//     super.key,
//     required this.isObscured,
//     required this.onTogglePassword,
//     required this.formKey,
//     required this.emailController,
//     required this.passwordController,
//     this.emailValidator,
//     this.passwordValidator,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Form(
//       key: formKey,
//       child: Column(
//         children: [
//           AuthTextField(
//             controller: emailController,
//             hint: 'Email Address',
//             icon: Icons.email_outlined,
//             keyboardType: TextInputType.emailAddress,
//             textInputAction: TextInputAction.next,
//             validator: emailValidator,
//           ),
//           // استخدام مسافة من نظام التصميم
//           AppSpacing.instance.verticalMD,
//           AuthTextField(
//             controller: passwordController,
//             hint: 'Password',
//             icon: Icons.lock_outline,
//             isPassword: true,
//             obscure: isObscured,
//             onToggle: onTogglePassword,
//             textInputAction: TextInputAction.done,
//             validator: passwordValidator,
//           ),
//         ],
//       ),
//     );
//   }
// }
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

        const SizedBox(height: 8),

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

        const SizedBox(height: 8),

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