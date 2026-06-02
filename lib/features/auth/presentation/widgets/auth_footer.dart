<<<<<<< HEAD
import 'package:finalproject/features/auth/presentation/pages/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/text_styles.dart';
=======
// import 'package:finalproject/features/auth/presentation/pages/register_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:finalproject/core/theme/app_colors.dart';
// import 'package:finalproject/core/theme/text_styles.dart';
// import 'package:finalproject/core/theme/app_spacing.dart'; // ✅ إضافة المسافات

// /// ==========================================================
// /// Auth Footer
// /// تذييل صفحات المصادقة: نص + رابط إجراء بدون أي تأثير خلفي.
// /// مبني على نظام التصميم (OOP)
// /// ==========================================================
// class AuthFooter extends StatelessWidget {
//   final String text;
//   final String actionText;
//   final VoidCallback onTap;

//   const AuthFooter({
//     super.key,
//     required this.text,
//     required this.actionText,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(top: 16.0), // مسافة علوية
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // 1. النص الأول (رمادي)
//           Text(
//             '$text ',
//             style: AppTextStyles.instance.bodySmall.copyWith(
//               color: AppColors.mediumGray, // رمادي متوسط بدلاً من darkText
//             ),
//           ),
//           // 2. النص الثاني (أزرق، رابط)
// InkWell(
//   onTap: () {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const RegisterPage(),
//       ),
//     );
//   },
//   overlayColor: WidgetStatePropertyAll(Colors.transparent),
//   child: Text(
//     'Create Account',
//     style: AppTextStyles.instance.labelLarge.copyWith(
//       color: AppColors.primaryBlue,
//       fontWeight: FontWeight.w700,
//       // decoration: TextDecoration.underline,
//     ),
//   ),
// )
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/core/theme/app_colors.dart';
>>>>>>> 60a7718fa0038509f62c28d28b2dd76b13afb4f6

class AuthFooter extends StatelessWidget {
  final String text;
  final String actionText;
  final VoidCallback onTap;

  const AuthFooter({
    super.key,
    required this.text,
    required this.actionText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // النص العادي التوضيحي (مثل: Don't have an account?)
        Text(
          text,
          // تم إصلاح خطأ التسمية واستدعاء الـ textSecondary الأصيل مع الحفاظ على مقاس الـ Token
          style: AppTextStyles.instance.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        ),

        const SizedBox(width: 4), // الفراغ الأفقي الدقيق والمثالي بين النصين

        // النص التفاعلي القابل للضغط (مثل: Sign Up)
        TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            overlayColor: Colors.transparent, // منع تغير لون الخلفية عند الضغط
            splashFactory: NoSplash.splashFactory, // لمسة احترافية لإلغاء الـ Splash المزعج للروابط كالأصل
          ),
          child: Text(
            actionText,
            // تطبيق الـ OOP الكامل واستدعاء توكن الروابط المركزي لحفظ الوزن والخط والألوان المتناسقة
            style: AppTextStyles.instance.link,
          ),
        ),
      ],
    );
  }
}