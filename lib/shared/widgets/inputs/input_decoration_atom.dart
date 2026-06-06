import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart'; // استدعاء ملف النصوص

class InputDecorationAtom {
  static InputDecoration build({
    required BuildContext context,
    required String hintText,
    required Widget prefixIcon,
    Widget? suffixIcon,
  }) {
    final cs = Theme.of(context).colorScheme;
    return InputDecoration(
      filled: true,
<<<<<<< HEAD
      fillColor: cs.surfaceContainerHighest.withValues(alpha: 0.7),
=======
      // التوافق مع التحديث الجديد لكودك الأصلي
      fillColor: AppColors.inputBackground.withValues(alpha: 0.7),
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d

      hintText: hintText,
      hintStyle: AppTextStyles.instance.hintText,

      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,

      contentPadding: AppSpacing.instance.inputPadding,

      enabledBorder: OutlineInputBorder(
        borderRadius: AppRadius.smdRadius,
        borderSide: BorderSide(
          color: cs.outlineVariant.withValues(alpha: 0.5),
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: AppRadius.smdRadius,
        borderSide: BorderSide(
          color: cs.primary,
          width: 1.5,
        ),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: AppRadius.smdRadius,
<<<<<<< HEAD
        borderSide: BorderSide(
          color: cs.error,
=======
        borderSide: const BorderSide(
          color: AppColors.accentBlue,
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d
        ),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: AppRadius.smdRadius,
<<<<<<< HEAD
        borderSide: BorderSide(
          color: cs.error,
=======
        borderSide: const BorderSide(
          color: AppColors.accentBlue,
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d
          width: 1.5,
        ),
      ),
    );
  }
}