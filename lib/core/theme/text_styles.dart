import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

abstract class TextTokens {
  TextStyle get displayLarge;
  TextStyle get headlineMedium;
  TextStyle get headlineSmall;
  TextStyle get titleLarge;
  TextStyle get bodyLarge;
  TextStyle get bodyMedium;
  TextStyle get bodySmall;
  TextStyle get labelLarge;
  TextStyle get inputText;
  TextStyle get hintText;
  // إضافة الأنواع الجديدة للـ Interface
  TextStyle get loadingTitle;
  TextStyle get loadingSubtitle;
  TextStyle get loadingStatus;
  TextStyle get loadingVersion;
}

class AppTextStyles implements TextTokens {
  AppTextStyles._();

  static final AppTextStyles instance = AppTextStyles._();

  // --- الأساسيات ---
  @override
  TextStyle get displayLarge => GoogleFonts.urbanist(
        fontSize: 48, fontWeight: FontWeight.bold, letterSpacing: 1.2, height: 1.2, color: AppColors.darkText,
      );

  @override
  TextStyle get headlineMedium => GoogleFonts.urbanist(
        fontSize: 22, fontWeight: FontWeight.bold, height: 1.3, color: AppColors.darkText,
      );

  @override
  TextStyle get headlineSmall => GoogleFonts.urbanist(
        fontSize: 18, fontWeight: FontWeight.w700, height: 1.3, color: AppColors.darkText,
      );

  @override
  TextStyle get titleLarge => GoogleFonts.urbanist(
        fontSize: 16, fontWeight: FontWeight.w600, height: 1.4, color: AppColors.darkText,
      );

  @override
  TextStyle get bodyLarge => GoogleFonts.urbanist(
        fontSize: 16, fontWeight: FontWeight.w500, height: 1.4, color: AppColors.darkText,
      );

  @override
  TextStyle get bodyMedium => GoogleFonts.urbanist(
        fontSize: 14, fontWeight: FontWeight.w400, height: 1.4, color: AppColors.mediumGray,
      );

  @override
  TextStyle get bodySmall => GoogleFonts.urbanist(
        fontSize: 12, fontWeight: FontWeight.w500, height: 1.3, color: AppColors.mediumGray,
      );

  @override
  TextStyle get labelLarge => GoogleFonts.urbanist(
        fontSize: 14, fontWeight: FontWeight.w600, height: 1.3, color: AppColors.darkText,
      );

  @override
  TextStyle get inputText => GoogleFonts.urbanist(
        fontSize: 14, fontWeight: FontWeight.w500, height: 1.4, color: AppColors.darkText,
      );

  @override
  TextStyle get hintText => GoogleFonts.urbanist(
        fontSize: 14, fontWeight: FontWeight.w400, height: 1.4, color: AppColors.mediumGray.withValues(alpha: 0.6),
      );

  // --- أنماط صفحة التحميل (Loading Page) ---
  @override
  TextStyle get loadingTitle => GoogleFonts.urbanist(
        fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.loadingTextWhite, height: 1.2,
      );

  @override
  TextStyle get loadingSubtitle => GoogleFonts.urbanist(
        fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.loadingTextLight, height: 1.2,
      );

  @override
  TextStyle get loadingStatus => GoogleFonts.urbanist(
        fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.loadingTextLight, height: 1.2,
      );

  @override
  TextStyle get loadingVersion => GoogleFonts.urbanist(
        fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.loadingTextFaint, height: 1.2,
      );

  // --- أنماط إضافية (Intro Page) ---
  TextStyle get introTitle => GoogleFonts.poppins(
        color: AppColors.black, fontSize: 34, height: 1.05, fontWeight: FontWeight.w700,
      );

  TextStyle get introSubtitle => GoogleFonts.poppins(
        color: AppColors.black.withValues(alpha: 0.56), fontSize: 14.8, height: 1.52, fontWeight: FontWeight.w400,
      );
}

// الـ Extension لسهولة تعديل الألوان لاحقاً
extension TextStyleX on TextStyle {
  TextStyle withColor(Color color) => copyWith(color: color);
}