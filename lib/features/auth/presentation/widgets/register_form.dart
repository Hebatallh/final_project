// import 'package:flutter/material.dart';
// import 'package:finalproject/core/theme/app_spacing.dart';
// import 'package:finalproject/features/auth/presentation/controller/auth_validators.dart';
// import 'package:finalproject/features/auth/presentation/controller/register_controller.dart';
// import 'package:finalproject/features/auth/presentation/widgets/authtextfield.dart';

// /// ==========================================================
// /// Register Form
// /// نموذج التسجيل: اسم + بريد + كلمة مرور + تأكيد كلمة المرور
// /// مبني على نظام التصميم (OOP)
// /// ==========================================================
// class RegisterForm extends StatelessWidget {
//   final GlobalKey<FormState> formKey;
//   final RegisterController controller;
//   final TextEditingController nameController;
//   final TextEditingController emailController;
//   final TextEditingController passwordController;
//   final TextEditingController confirmPasswordController;

//   const RegisterForm({
//     super.key,
//     required this.formKey,
//     required this.controller,
//     required this.nameController,
//     required this.emailController,
//     required this.passwordController,
//     required this.confirmPasswordController,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Form(
//       key: formKey,
//       child: Column(
//         children: [
//           // حقل الاسم
//           AuthTextField(
//             controller: nameController,
//             hint: 'Full Name',
//             icon: Icons.person_outline,
//             textInputAction: TextInputAction.next,
//             validator: AuthValidators.name,
//           ),
//           // مسافة من النظام (16dp لتتناسق مع AuthForm)
//           AppSpacing.instance.verticalMD,
//           // حقل البريد
//           AuthTextField(
//             controller: emailController,
//             hint: 'Email Address',
//             icon: Icons.email_outlined,
//             keyboardType: TextInputType.emailAddress,
//             textInputAction: TextInputAction.next,
//             validator: AuthValidators.email,
//           ),
//           AppSpacing.instance.verticalMD,
//           // حقل كلمة المرور
//           AuthTextField(
//             controller: passwordController,
//             hint: 'Password',
//             icon: Icons.lock_outline,
//             isPassword: true,
//             obscure: controller.passwordObscured,
//             onToggle: controller.togglePassword,
//             textInputAction: TextInputAction.next,
//             validator: AuthValidators.password,
//           ),
//           AppSpacing.instance.verticalMD,
//           // حقل تأكيد كلمة المرور
//           AuthTextField(
//             controller: confirmPasswordController,
//             hint: 'Confirm Password',
//             icon: Icons.lock_reset_outlined,
//             isPassword: true,
//             obscure: controller.confirmPasswordObscured,
//             onToggle: controller.toggleConfirmPassword,
//             textInputAction: TextInputAction.done,
//             validator: (value) {
//               return AuthValidators.confirmPassword(
//                 value,
//                 passwordController.text,
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }