// import 'package:flutter/material.dart';
// import 'package:finalproject/core/theme/app_colors.dart';
// import 'package:finalproject/core/theme/app_icon_styles.dart';
// import 'package:finalproject/core/theme/app_raduis.dart';
// import 'package:finalproject/core/theme/app_shadows.dart';
// import 'package:finalproject/core/theme/app_spacing.dart';
// import 'package:finalproject/core/theme/text_styles.dart';

// /// ==========================================================
// /// Fingerprint Button
// /// زر بصمة موحد يلتزم بنظام التصميم (OOP).
// /// يستخدم الألوان والأيقونات والنصوص والمسافات المركزية.
// /// ==========================================================
// class FingerprintButton extends StatelessWidget {
//   final VoidCallback? onTap;
//   final String label;

//   const FingerprintButton({
//     super.key,
//     this.onTap,
//     this.label = 'Fingerprint',
//   });

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: AppRadius.instance.small, // 12dp
//       child: Padding(
//         padding: AppSpacing.instance.only(
//           top: AppSpacing.instance.sm,
//           bottom: AppSpacing.instance.sm,
//           left: AppSpacing.instance.sm,
//           right: AppSpacing.instance.sm,
//         ), // 8dp حشوة حول المحتوى
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // دائرة الأيقونة مع ظل
//             Container(
//               padding: EdgeInsets.all(12), // حجم داخلي مناسب للدائرة
//               decoration: BoxDecoration(
//                 color: AppColors.white,
//                 shape: BoxShape.circle,
//                 boxShadow: AppShadows.instance.card, // استخدام ظل البطاقة الناعم
//               ),
//               child: Icon(
//                 Icons.fingerprint,
//                 color: AppColors.primaryBlue,
//                 size: AppIconStyles.instance.active, // 26dp من نظام الأيقونات
//               ),
//             ),
//             // مسافة بين الأيقونة والنص
//             AppSpacing.instance.verticalSM,
//             // النص
//             Text(
//               label,
//               style: AppTextStyles.instance.bodySmall.copyWith(
//                 color: AppColors.white.withValues(alpha: 0.7),
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }