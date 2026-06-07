import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppGradients {
  AppGradients._();

  /// التدرج الرئيسي للهوية البصرية
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      AppColors.legacyPrimary,
      AppColors.legacySecondary,
    ],
  );

  /// خلفيات صفحات المصادقة
  static const LinearGradient authBackground = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFFEFEFE),
      AppColors.background,
    ],
  );

  /// تأثير خفيف للبطاقات المميزة
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0x0D0091DA),
      Color(0x0D00E5FF),
    ],
  );

  static const LinearGradient sectionCardGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [AppColors.intelGradStart, AppColors.gradTeal],
);

  /// Scan button gradient
  static const LinearGradient scanButtonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.scanButtonBlue, AppColors.scanBlueBorder],
  );

  /// Overlay gradient for scan capture buttons
  static const LinearGradient scanOverlayGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.scanGreen, AppColors.scanGreen600],
  );

  /// Progress card gradient
  static const LinearGradient progressCardGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x26FF7043), Color(0x0AFF7043)],
  );
}