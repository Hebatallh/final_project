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
}

class AppTextStyles implements TextTokens {
  AppTextStyles._();

  static final AppTextStyles instance = AppTextStyles._();

  @override
  TextStyle get displayLarge => GoogleFonts.urbanist(
        fontSize: 48,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
        height: 1.2,
        color: AppColors.darkText,
      );

  @override
  TextStyle get headlineMedium => GoogleFonts.urbanist(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        height: 1.3,
        color: AppColors.darkText,
      );

  @override
  TextStyle get headlineSmall => GoogleFonts.urbanist(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        height: 1.3,
        color: AppColors.darkText,
      );

  @override
  TextStyle get titleLarge => GoogleFonts.urbanist(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.4,
        color: AppColors.darkText,
      );


  @override
  TextStyle get bodyLarge => GoogleFonts.urbanist(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        height: 1.4,
        color: AppColors.darkText,
      );

  @override
  TextStyle get bodyMedium => GoogleFonts.urbanist(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: AppColors.mediumGray,
      );

  @override
  TextStyle get bodySmall => GoogleFonts.urbanist(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 1.3,
        color: AppColors.mediumGray,
      );


  @override
  TextStyle get labelLarge => GoogleFonts.urbanist(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: AppColors.darkText,
      );


  @override
  TextStyle get inputText => GoogleFonts.urbanist(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 1.4,
        color: AppColors.darkText,
      );

  @override
  TextStyle get hintText => GoogleFonts.urbanist(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: AppColors.mediumGray.withValues(alpha: 0.6),
      );

  // =========================================================
  // 🎯 Intro Page Styles (Poppins)
  // =========================================================

  TextStyle get introTitle => GoogleFonts.poppins(
        color: AppColors.black,
        fontSize: 34,
        height: 1.05,
        letterSpacing: 0,
        fontWeight: FontWeight.w700,
      );

  TextStyle get introSubtitle => GoogleFonts.poppins(
        color: AppColors.black.withValues(alpha: 0.56),
        fontSize: 14.8,
        height: 1.52,
        letterSpacing: 0,
        fontWeight: FontWeight.w400,
      );
}

extension TextStyleX on TextStyle {
  TextStyle withColor(Color color) {
    return copyWith(color: color);
  }
}