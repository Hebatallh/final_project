// // lib/shared/widgets/social_login_button.dart

// import 'package:flutter/material.dart';
// import 'package:finalproject/core/theme/app_colors.dart';
// import 'package:finalproject/core/theme/app_raduis.dart';
// import 'package:finalproject/core/theme/text_styles.dart';

// /// ==========================================================
// /// Social Login Button
// /// زر تسجيل الدخول عبر الوسائط الاجتماعية (Google, Apple...)
// /// تصميم شريطي (Outlined) مع أيقونة + نص.
// /// ==========================================================
// class SocialLoginButton extends StatelessWidget {
//   final String label;
//   final String iconPath;
//   final VoidCallback onTap;

//   const SocialLoginButton({
//     super.key,
//     required this.label,
//     required this.iconPath,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return OutlinedButton(
//       onPressed: onTap,
//       style: OutlinedButton.styleFrom(
//         padding: const EdgeInsets.symmetric(vertical: 14),
//         shape: RoundedRectangleBorder(
//           borderRadius: AppRadius.instance.button,
//         ),
//         side: const BorderSide(color: AppColors.border),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           // 1. الأيقونة
//           Image.asset(
//             iconPath,
//             height: 30,
//             width: 30,
//             fit: BoxFit.contain,
//           ),
//           const SizedBox(width: 12),
//           // 2. النص
//           Text(
//             label,
//             style: AppTextStyles.instance.bodyMedium.copyWith(
//               color: AppColors.darkText,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/app_icon_styles.dart';

class SocialLoginButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color? iconColor;
  final String? tooltip;

  const SocialLoginButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.iconColor,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip ?? '',
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: AppColors.background, // ✅ استخدام AppColors.white بدلاً من surface
          borderRadius: AppRadius.smdRadius, // ✅ استخدام smdRadius (14px)
          border: Border.all(
            color: AppColors.border, // ✅ استخدام AppColors.border
            width: 1,
          ),
        ),
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            padding: EdgeInsets.zero,
            side: BorderSide.none,
            shape: RoundedRectangleBorder(
              borderRadius: AppRadius.smdRadius,
            ),
          ),
          // ✅ استخدام AppIconStyle.instance.medium مع الإعدادات الموحدة
          child: AppIconStyle.instance.medium(
            icon,
            color: iconColor ?? AppColors.inputSuffixIcon,
          ),
        ),
      ),
    );
  }
}