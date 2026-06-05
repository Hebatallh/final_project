import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart'; // استدعاء ملف النصوص

class InputDecorationAtom {
  static InputDecoration build({
    required String hintText,
    required Widget prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      filled: true,
      // التوافق مع التحديث الجديد لكودك الأصلي
      fillColor: AppColors.inputBackground.withValues(alpha: 0.7),

      hintText: hintText,
      // ربط التلميح بـ OOP الهوية الأصلية بدلاً من رمادي يدوي عشوائي
      hintStyle: AppTextStyles.instance.hintText,

      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,

      contentPadding: AppSpacing.instance.inputPadding,

      // تثبيت انحناء الحواف 14 (smdRadius) والألوان المتناسقة للأصل تماماً
      enabledBorder: OutlineInputBorder(
        borderRadius: AppRadius.smdRadius,
        borderSide: BorderSide(
          color: AppColors.border.withValues(alpha: 0.5),
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: AppRadius.smdRadius,
        borderSide: const BorderSide(
          color: AppColors.primary,
          width: 1.5,
        ),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: AppRadius.smdRadius,
        borderSide: const BorderSide(
          color: AppColors.accentBlue,
        ),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: AppRadius.smdRadius,
        borderSide: const BorderSide(
          color: AppColors.accentBlue,
          width: 1.5,
        ),
      ),
    );
  }
}