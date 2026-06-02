// abstract class IconTokens {
//   double get small;
//   double get medium;
//   double get large;
//   double get active;
//   double get inactive;
// }

// class AppIconStyles implements IconTokens {
//   AppIconStyles._();
//   static final AppIconStyles instance = AppIconStyles._();

//   @override
//   double get small => 16;

//   @override
//   double get medium => 20;

//   @override
//   double get large => 28;

//   @override
//   double get active => 26;

//   @override
//   double get inactive => 22;
// }


import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppIconStyle {
  AppIconStyle._();

  static final AppIconStyle instance = AppIconStyle._();

  // =========================
  // Sizes
  // =========================
  static const double xs = 16;
  static const double sm = 20;
  static const double md = 24;
  static const double lg = 28;
  static const double xl = 32;
  static const double xxl = 40; // تم إضافته ليتطابق مع حجم أيقونة الشعار (40)

  // =========================
  // Colors (semantic)
  // =========================
  Color get primary => AppColors.primary;
  Color get secondary => AppColors.textSecondary;
  Color get disabled => AppColors.border;
  Color get inverse => Colors.white;

  // =========================
  // Icon builders
  // =========================
  Icon small(IconData icon, {Color? color}) {
    return Icon(icon, size: sm, color: color ?? secondary);
  }

  Icon medium(IconData icon, {Color? color}) {
    return Icon(icon, size: md, color: color ?? secondary);
  }

  Icon large(IconData icon, {Color? color}) {
    return Icon(icon, size: lg, color: color ?? primary);
  }

  // =========================
  // Auth-specific icons (تعديل المقاييس لتطابق الأصل بدقة)
  // =========================

  /// أيقونة البريد الإلكتروني والقفل داخل الحقول (الأصل: 22 ولون رمادي غامق)
  Icon authPrefix(IconData icon) {
    return Icon(
      icon,
      size: 22, 
      color: AppColors.textSecondary,
    );
  }

  /// أيقونة العين لإظهار وإخفاء كلمة المرور (الأصل: 22 ولون رمادي غامق)
  Icon authVisibility(IconData icon) {
    return Icon(
      icon,
      size: 22,
      color: AppColors.textSecondary,
    );
  }
}