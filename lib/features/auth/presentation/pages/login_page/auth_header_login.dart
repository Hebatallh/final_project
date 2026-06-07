import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/text_styles.dart'; // تم تعديل المسار ليتطابق مع المنظومة
import 'package:finalproject/core/theme/app_animations.dart';
import 'package:flutter_animate/flutter_animate.dart'; // مهم للحصول على الـ .ms extensions
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';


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
              color: AppColors.primary,
            ),
          ),
        ),

        AppSpacing.instance.verticalSM,

        // 2. الوصف الفرعي يتحرك من اليمين (begin: 0.3) بتأخير 200 ملي ثانية ليعطي انسيابية معاكسة فخمة
        AppAnimations.slideInX(
          delay: 200.ms,
          begin: 0.3,
          child: Text(
            subtitle,
            textAlign: textAlign,
            style: AppTextStyles.instance.bodyMedium.copyWith(
              color: AppColors.secondary,
            ),
          ),
        ),
      ],
    );
  }
}