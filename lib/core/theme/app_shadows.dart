import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppShadows {
  // 1. ظل التوهج الأساسي (مطابق للصورة تماماً)
  static List<BoxShadow> get buttonGlow => [
    BoxShadow(
      // التوهج من جهة اليسار (اللون السماوي)
      color: const Color(0xFF00E5FF).withValues(alpha: 0.35),
      blurRadius: 25,
      spreadRadius: 1,
      offset: const Offset(-4, 6),
    ),
    BoxShadow(
      // التوهج من جهة اليمين (اللون البنفسجي)
      color: const Color(0xFF7C4DFF).withValues(alpha: 0.25),
      blurRadius: 25,
      spreadRadius: 1,
      offset: const Offset(4, 6),
    ),
  ];

  // 2. الظل الناعم الذي كان عندك (جميل للحقول أو البطاقات)
  static List<BoxShadow> get softShadow => [
    BoxShadow(
      color: AppColors.buttonGradientStart.withValues(alpha: 0.22),
      blurRadius: 50,
      offset: const Offset(0, 9),
    ),
    BoxShadow(
      color: AppColors.primaryBlue.withValues(alpha: 0.23),
      blurRadius: 20,
      offset: const Offset(0, 10),
    ),
  ];

  // 3. تأثير الـ Glass (جيد جداً للبطاقة الكبيرة خلف الحقول)
  static BoxDecoration get blurOverlay => BoxDecoration(
    color: Colors.white.withValues(alpha: 0.06),
    backgroundBlendMode: BlendMode.overlay,
  );
}
