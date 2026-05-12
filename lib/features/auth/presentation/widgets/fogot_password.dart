import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
// لا تنسَ استيراد ملف AppTextStyles هنا

class ForgotPassword extends StatelessWidget {
  final VoidCallback onTap;

  const ForgotPassword({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Align(
      // centerEnd تتكيف تلقائياً مع لغة الجهاز (يمين للإنجليزي، يسار للعربي)
      alignment: AlignmentDirectional.centerEnd,
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          // إزالة الحواف الافتراضية الكبيرة للزر إذا أردت مساحة أضيق
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: Text(
          'Forgot password?',
          style: TextStyle(
            color: AppColors.white, // يفضل ربطها بـ Theme كما فعلنا سابقاً
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
