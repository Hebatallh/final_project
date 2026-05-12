import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const primaryBlue = Color(0xff4a8df4);
  static const primary = primaryBlue; // أضفنا هذا ليتناسب مع الـ TextField
  static const buttonGradientStart = Color(0xFF6DB0FF);
  static const buttonGradientEnd = Color(0xFF4A8DF4);

  static const spineGlow = Color(0xFF00D2FF);

  // Neutrals
  static const white = Color(0xFFFFFFFF);
  static const iceBackground = Color(0xFFF4F7FB);
  static const darkText = Color(0xFF1C1C1E);
  static const mediumGray = Color(0xFF8E8E93);

  // 🔥 الإضافات الجديدة لحل مشكلة الأخطاء:
  static const Color icon = mediumGray; // أو أي لون تفضله للأيقونات
  static const Color inputFill = Color(
    0xFFF0F4F8,
  ); // لون فاتح متناسق مع iceBackground
  static const Color border = Color(0xFFD1D9E6);
  static const Color divider = Color(0xFFD1D9E6);

  // Alerts
  static const heatRed = Color(0xFFFF4D4F);
  static const warningOrange = Color(0xFFFFA940);
  static const mildBlue = Color(0xFF73A8F7);
}
