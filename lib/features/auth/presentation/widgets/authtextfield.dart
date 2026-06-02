// import 'package:flutter/material.dart';
// import 'package:finalproject/core/theme/app_colors.dart';
// import 'package:finalproject/core/theme/app_icon_styles.dart';
// import 'package:finalproject/core/theme/app_raduis.dart';
// import 'package:finalproject/core/theme/app_spacing.dart';
// import 'package:finalproject/core/theme/text_styles.dart';

// /// ==========================================================
// /// Auth Text Field (النسخة الوحيدة والنهائية)
// /// حقل إدخال موحد لجميع النماذج في التطبيق.
// /// يجمع بين تصميم النظام (OOP) ومرونة التحكم الخارجي.
// /// ==========================================================
// class AuthTextField extends StatelessWidget {
//   final String hint;
//   final IconData icon;
//   final bool isPassword;
//   final bool obscure;
//   final VoidCallback? onToggle;
//   final TextEditingController? controller;
//   final String? Function(String?)? validator;
//   final TextInputType? keyboardType;
//   final TextInputAction? textInputAction;

//   // 🔥 يمكن تمرير FocusNode اختياريًا من الخارج (لحالات متقدمة)
//   final FocusNode? focusNode;

//   const AuthTextField({
//     super.key,
//     required this.hint,
//     required this.icon,
//     this.isPassword = false,
//     this.obscure = false,
//     this.onToggle,
//     this.controller,
//     this.validator,
//     this.keyboardType,
//     this.textInputAction,
//     this.focusNode,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       controller: controller,
//       obscureText: obscure,
//       validator: validator,
//       keyboardType: keyboardType,
//       textInputAction: textInputAction,
//       focusNode: focusNode,
//       style: AppTextStyles.instance.inputText,
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle: AppTextStyles.instance.hintText,

//         prefixIcon: Icon(icon, color: AppColors.icon),

//         suffixIcon: isPassword
//             ? IconButton(
//                 icon: Icon(
//                   obscure ? Icons.visibility_off : Icons.visibility,
//                   color: AppColors.icon,
//                   size: AppIconStyles.instance.medium,
//                 ),
//                 onPressed: onToggle,
//               )
//             : null,

//         filled: true,
//         fillColor: AppColors.inputFill,

//         contentPadding: EdgeInsets.symmetric(
//           vertical: AppSpacing.instance.sm,
//           horizontal: AppSpacing.instance.md,
//         ),

//         // حدود متكاملة
//         enabledBorder: OutlineInputBorder(
//           borderRadius: AppRadius.instance.input,
//           borderSide: const BorderSide(color: AppColors.border),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: AppRadius.instance.input,
//           borderSide: const BorderSide(color: AppColors.primaryBlue, width: 2),
//         ),
//         errorBorder: OutlineInputBorder(
//           borderRadius: AppRadius.instance.input,
//           borderSide: const BorderSide(color: AppColors.heatRed),
//         ),
//         focusedErrorBorder: OutlineInputBorder(
//           borderRadius: AppRadius.instance.input,
//           borderSide: const BorderSide(color: AppColors.heatRed, width: 2),
//         ),
//       ),
//     );
//   }
// }