// import 'package:flutter/material.dart';
// import 'package:finalproject/core/theme/app_colors.dart';
// import 'package:finalproject/core/theme/app_spacing.dart';
// import 'package:finalproject/core/theme/text_styles.dart';

// class AuthPageHeader extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final String? illustrationPath;

//   const AuthPageHeader({
//     super.key,
//     required this.title,
//     required this.subtitle,
//     this.illustrationPath,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 240,
//       child: Stack(
//         clipBehavior: Clip.none,
//         children: [
//           /// =========================
//           /// Background Illustration
//           /// =========================
//           if (illustrationPath != null)
//             Positioned(
//               right: -20,
//               top: -10,
//               child: Opacity(
//                 opacity: 0.78,
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(36),
//                   child: ShaderMask(
//                     shaderCallback: (Rect bounds) {
//                       return const LinearGradient(
//                         begin: Alignment.topRight,
//                         end: Alignment.bottomLeft,
//                         colors: [
//                           Colors.white,
//                           Colors.white70,
//                           Colors.transparent,
//                         ],
//                         stops: [0.0, 0.55, 1.0],
//                       ).createShader(bounds);
//                     },
//                     blendMode: BlendMode.dstIn,
//                     child: Image.asset(
//                       illustrationPath!,
//                       height: 340,
//                       fit: BoxFit.contain,
//                     ),
//                   ),
//                 ),
//               ),
//             ),

//           /// =========================
//           /// Title & Subtitle
//           /// =========================
//           Padding(
//             padding: const EdgeInsets.only(
//               top: 50,
//               left: 4,
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   textAlign: TextAlign.left,
//                   style:
//                       AppTextStyles.instance.displayLarge.copyWith(
//                     fontSize: 34,
//                     fontWeight: FontWeight.w800,
//                     color: AppColors.darkText,
//                     letterSpacing: -0.5,
//                   ),
//                 ),

//                 AppSpacing.instance.verticalSM,

//                 SizedBox(
//                   width: 260,
//                   child: Text(
//                     subtitle,
//                     textAlign: TextAlign.left,
//                     style:
//                         AppTextStyles.instance.bodyLarge.copyWith(
//                       color: AppColors.mediumGray,
//                       height: 1.7,
//                       fontWeight: FontWeight.w400,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/text_styles.dart'; // تم تعديل المسار ليتطابق مع المنظومة
import 'package:finalproject/core/theme/app_animations.dart';
import 'package:flutter_animate/flutter_animate.dart'; // مهم للحصول على الـ .ms extensions
import 'package:finalproject/core/theme/app_colors.dart';


class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final CrossAxisAlignment alignment;

  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.alignment = CrossAxisAlignment.center,
  });

  // دالة مساعدة لتحويل نوع محاذاة الـ Column إلى ما يقابله في النصوص تلقائياً
  TextAlign _getTextAlign() {
    switch (alignment) {
      case CrossAxisAlignment.start:
        return TextAlign.left;
      case CrossAxisAlignment.end:
        return TextAlign.right;
      default:
        return TextAlign.center;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textAlign = _getTextAlign();

    return Column(
      crossAxisAlignment: alignment,
      children: [
        // 1. عنوان "Welcome Back" يتحرك من اليسار (begin: -0.3) بتأخير 200 ملي ثانية كالأصل تماماً
        AppAnimations.slideInX(
          delay: 200.ms,
          begin: -0.3, 
          child: Text(
            title,
            textAlign: textAlign,
            style: AppTextStyles.instance.displayMedium.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
        ),

        const SizedBox(height: 8),

        // 2. الوصف الفرعي يتحرك من اليمين (begin: 0.3) بتأخير 200 ملي ثانية ليعطي انسيابية معاكسة فخمة
        AppAnimations.slideInX(
          delay: 200.ms,
          begin: 0.3,
          child: Text(
            subtitle,
            textAlign: textAlign,
            style: AppTextStyles.instance.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}