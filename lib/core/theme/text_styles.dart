// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'app_colors.dart';

// abstract class TextTokens {
//   TextStyle get displayLarge;
//   TextStyle get headlineMedium;
//   TextStyle get headlineSmall;
//   TextStyle get titleLarge;
//   TextStyle get bodyLarge;
//   TextStyle get bodyMedium;
//   TextStyle get bodySmall;
//   TextStyle get labelLarge;
//   TextStyle get inputText;
//   TextStyle get hintText;
//   // إضافة الأنواع الجديدة للـ Interface
//   TextStyle get loadingTitle;
//   TextStyle get loadingSubtitle;
//   TextStyle get loadingStatus;
//   TextStyle get loadingVersion;
// }

// class AppTextStyles implements TextTokens {
//   AppTextStyles._();

//   static final AppTextStyles instance = AppTextStyles._();

//   // --- الأساسيات ---
//   @override
//   TextStyle get displayLarge => GoogleFonts.urbanist(
//         fontSize: 48, fontWeight: FontWeight.bold, letterSpacing: 1.2, height: 1.2, color: AppColors.darkText,
//       );

//   @override
//   TextStyle get headlineMedium => GoogleFonts.urbanist(
//         fontSize: 22, fontWeight: FontWeight.bold, height: 1.3, color: AppColors.darkText,
//       );

//   @override
//   TextStyle get headlineSmall => GoogleFonts.urbanist(
//         fontSize: 18, fontWeight: FontWeight.w700, height: 1.3, color: AppColors.darkText,
//       );

//   @override
//   TextStyle get titleLarge => GoogleFonts.urbanist(
//         fontSize: 16, fontWeight: FontWeight.w600, height: 1.4, color: AppColors.darkText,
//       );

//   @override
//   TextStyle get bodyLarge => GoogleFonts.urbanist(
//         fontSize: 16, fontWeight: FontWeight.w500, height: 1.4, color: AppColors.darkText,
//       );

//   @override
//   TextStyle get bodyMedium => GoogleFonts.urbanist(
//         fontSize: 14, fontWeight: FontWeight.w400, height: 1.4, color: AppColors.mediumGray,
//       );

//   @override
//   TextStyle get bodySmall => GoogleFonts.urbanist(
//         fontSize: 12, fontWeight: FontWeight.w500, height: 1.3, color: AppColors.mediumGray,
//       );

//   @override
//   TextStyle get labelLarge => GoogleFonts.urbanist(
//         fontSize: 14, fontWeight: FontWeight.w600, height: 1.3, color: AppColors.darkText,
//       );

//   @override
//   TextStyle get inputText => GoogleFonts.urbanist(
//         fontSize: 14, fontWeight: FontWeight.w500, height: 1.4, color: AppColors.darkText,
//       );

//   @override
//   TextStyle get hintText => GoogleFonts.urbanist(
//         fontSize: 14, fontWeight: FontWeight.w400, height: 1.4, color: AppColors.mediumGray.withValues(alpha: 0.6),
//       );

//   // --- أنماط صفحة التحميل (Loading Page) ---
//   @override
//   TextStyle get loadingTitle => GoogleFonts.urbanist(
//         fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.loadingTextWhite, height: 1.2,
//       );

//   @override
//   TextStyle get loadingSubtitle => GoogleFonts.urbanist(
//         fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.loadingTextLight, height: 1.2,
//       );

//   @override
//   TextStyle get loadingStatus => GoogleFonts.urbanist(
//         fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.loadingTextLight, height: 1.2,
//       );

//   @override
//   TextStyle get loadingVersion => GoogleFonts.urbanist(
//         fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.loadingTextFaint, height: 1.2,
//       );

//   // --- أنماط إضافية (Intro Page) ---
//   TextStyle get introTitle => GoogleFonts.poppins(
//         color: AppColors.black, fontSize: 34, height: 1.05, fontWeight: FontWeight.w700,
//       );

//   TextStyle get introSubtitle => GoogleFonts.poppins(
//         color: AppColors.black.withValues(alpha: 0.56), fontSize: 14.8, height: 1.52, fontWeight: FontWeight.w400,
//       );
// }

// // الـ Extension لسهولة تعديل الألوان لاحقاً
// extension TextStyleX on TextStyle {
//   TextStyle withColor(Color color) => copyWith(color: color);
// }
 import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

abstract class TextTokens {
  TextStyle get displayLarge;
  TextStyle get displayMedium;
  TextStyle get displaySmall;

  TextStyle get headlineMedium;
  TextStyle get headlineSmall;

  TextStyle get titleLarge;
  TextStyle get titleMedium;

  TextStyle get bodyLarge;
  TextStyle get bodyMedium;
  TextStyle get bodySmall;

  TextStyle get labelLarge;
  TextStyle get labelMedium;
  TextStyle get labelSmall;

  TextStyle get inputText;
  TextStyle get hintText;

  TextStyle get button;
  TextStyle get link;
  TextStyle get divider;
  TextStyle get error;
}

class AppTextStyles implements TextTokens {
  AppTextStyles._();

  static final AppTextStyles instance = AppTextStyles._();

  TextStyle get _base => GoogleFonts.urbanist(
        color: AppColors.textPrimary,
      );

  // ==========================================================
  // Display
  // ==========================================================

  @override
  TextStyle get displayLarge => _base.copyWith(
        fontSize: 48,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
        height: 1.2,
      );

  @override
  /// تم ضبطه على 30 و FontWeight.bold ليطابق نص "Welcome Back" الأصلي تماماً
  @override
  TextStyle get displayMedium => _base.copyWith(
        fontSize: 30,
        fontWeight: FontWeight.bold,
        letterSpacing: 2,
        height: 1.25,
      );

  @override
  TextStyle get displaySmall => _base.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w900,
        letterSpacing: -0.5,
        height: 1.35,
      );

  // ==========================================================
  // Headlines
  // ==========================================================

  @override
  TextStyle get headlineMedium => _base.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        height: 1.3,
      );

  @override
  TextStyle get headlineSmall => _base.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        fontFamily: 'Urbanist',
        // FontWeight.getFont('Urbanist').fontWeight,
         // يعتمد على الـ w700 الافتراضي
        height: 1.3,
      );

  // ==========================================================
  // Titles
  // ==========================================================

  @override
  TextStyle get titleLarge => _base.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.4,
      );

  @override
  TextStyle get titleMedium => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.4,
      );

  // ==========================================================
  // Body
  // ==========================================================

  @override
  TextStyle get bodyLarge => _base.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.2,
        height: 1.8,
      );

  @override
  /// تم ضبطه ليتوافق مع نصوص المساعدة الفرعية ونصوص التبديل (14 بكسل)
  @override
  TextStyle get bodyMedium => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 1.4,
        color: AppColors.textSecondary,
      );

  @override
  TextStyle get bodySmall => _base.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 1.3,
        color: AppColors.textSecondary,
      );

  // ==========================================================
  // Labels
  // ==========================================================

  @override
  TextStyle get labelLarge => _base.copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.3,
        height: 1.3,
      );

  @override
  TextStyle get labelMedium => _base.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 1.3,
        color: AppColors.textSecondary,
      );

  @override
  TextStyle get labelSmall => _base.copyWith(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        height: 1.3,
        color: AppColors.textSecondary,
      );

  // ==========================================================
// Inputs (تم رفع المقاس إلى 15 ليطابق الأصل تماماً)
  // ==========================================================

  @override
  TextStyle get inputText => _base.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        height: 1.4,
      );

  @override
  TextStyle get hintText => _base.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.normal,
        color: AppColors.textHint,
        height: 1.4,
      );

  // ==========================================================
  // المكونات الإضافية المكتملة لتفادي أخطاء الكومبايلر وتطابق التصميم
  // ==========================================================

  @override
  TextStyle get button => _base.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      );

  @override
  TextStyle get link => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: AppColors.primary,
      );

  @override
  TextStyle get divider => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.textHint,
      );

  @override
  TextStyle get error => _base.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.error,
      );
}