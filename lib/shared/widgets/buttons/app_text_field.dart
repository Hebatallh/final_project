// // lib/shared/widgets/app_text_field.dart

// import 'package:flutter/material.dart';
// import '../../../core/theme/app_colors.dart';

// class AppTextField extends StatefulWidget {
//   final String hintText;
//   final IconData prefixIcon;

//   // 🔥 إضافات احترافية
//   final bool isPassword;
//   final TextEditingController? controller;
//   final String? Function(String?)? validator;
//   final TextInputType keyboardType;

//   const AppTextField({
//     super.key,
//     required this.hintText,
//     required this.prefixIcon,
//     this.isPassword = false,
//     this.controller,
//     this.validator,
//     this.keyboardType = TextInputType.text,
//   });

//   @override
//   State<AppTextField> createState() => _AppTextFieldState();
// }

// class _AppTextFieldState extends State<AppTextField> {
//   bool _obscureText = true; // 🔒 private (Encapsulation)
//   bool _isFocused = false; // 🔒 private

//   final FocusNode _focusNode = FocusNode();

//   @override
//   void initState() {
//     super.initState();

//     // 🔥 نراقب الفوكس
//     _focusNode.addListener(() {
//       setState(() {
//         _isFocused = _focusNode.hasFocus;
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _focusNode.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.circular(12),

//         // 🔥 يتغير اللون عند الفوكس
//         border: Border.all(
//           color: _isFocused ? AppColors.primaryBlue : AppColors.iceBackground,
//           width: 1.2,
//         ),
//       ),
//       child: TextFormField(
//         controller: widget.controller,
//         focusNode: _focusNode,
//         validator: widget.validator,
//         keyboardType: widget.keyboardType,

//         obscureText: widget.isPassword ? _obscureText : false,

//         decoration: InputDecoration(
//           hintText: widget.hintText,
//           hintStyle: const TextStyle(color: AppColors.mediumGray, fontSize: 14),

//           // 🔹 أيقونة البداية
//           prefixIcon: Icon(
//             widget.prefixIcon,
//             color: AppColors.mediumGray,
//             size: 20,
//           ),

//           // 🔐 زر الباسورد
//           suffixIcon: widget.isPassword
//               ? IconButton(
//                   icon: Icon(
//                     _obscureText ? Icons.visibility_off : Icons.visibility,
//                     color: AppColors.mediumGray,
//                   ),
//                   onPressed: () {
//                     setState(() {
//                       _obscureText = !_obscureText;
//                     });
//                   },
//                 )
//               : null,

//           border: InputBorder.none,

//           // 🔥 spacing أدق
//           contentPadding: const EdgeInsets.symmetric(
//             horizontal: 16,
//             vertical: 14,
//           ),
//         ),
//       ),
//     );
//   }
// }
