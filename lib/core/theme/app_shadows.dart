import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppShadows {
  AppShadows._();

  /// 1. ظل مؤشر التبديل العلوي (Sign In Tab) - تم تعديله ليطابق الأصل بدقة
  static final List<BoxShadow> toggleTab = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.05),
      blurRadius: 4,
      offset: const Offset(0, 2),
    ),
  ];

  /// 2. ظل أيقونة الشعار المركزية المربعة
  static final List<BoxShadow> logoIcon = [
    BoxShadow(
      color: AppColors.primary.withValues(alpha: 0.25),
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
  ];

  /// 3. ظل زر الدخول الرئيسي (الوهج المشع السفلي المتناسق)
  static final List<BoxShadow> primaryButton = [
    BoxShadow(
      color: AppColors.primary.withValues(alpha: 0.30),
      blurRadius: 24,
      spreadRadius: 0,
      offset: const Offset(0, 10), // تأثير الطفو الجمالي الأصلي
    ),
  ];

  /// 4. ظل خفيف للبطاقات
  static final List<BoxShadow> cardLight = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.05),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];

  /// 5. ظل متوسط للبطاقات
  static final List<BoxShadow> cardMedium = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.08),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];

  /// 6. ظل بارز للبطاقات المميزة
  static final List<BoxShadow> cardProminent = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.10),
      blurRadius: 24,
      spreadRadius: 0,
      offset: const Offset(0, 8),
    ),
  ];

  /// 7. ظل النجاح الأخضر
  static final List<BoxShadow> successShadow = [
    BoxShadow(
      color: AppColors.scanGreen.withValues(alpha: 0.3),
      blurRadius: 16,
      spreadRadius: 2,
    ),
  ];

  /// 8. ظل غامق (خلفية المسح)
  static final List<BoxShadow> scanOverlay = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.2),
      blurRadius: 8,
      offset: const Offset(0, 4),
    ),
  ];
}