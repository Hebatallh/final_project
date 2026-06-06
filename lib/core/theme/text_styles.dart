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
// }[02/06/2026 22:38] 𝒜’ℒ𝒜𝒜: import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';
 import 'package:flutter/material.dart';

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

  /// القاعدة الأساسية للخطوط تعتمد على Urbanist وتأخذ اللون الداكن الموحد للتطبيق
  TextStyle get _base => GoogleFonts.urbanist(
        color: AppColors.darkText,
      );

  // ==========================================================
  // 🌟 Display Styles (الواجهات والعناوين الضخمة)
  // ==========================================================

  @override
  TextStyle get displayLarge => _base.copyWith(
        fontSize: 48,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
        height: 1.2,
      );

  @override
  /// مضبوط بدقة ليطابق نص الترحيب العريض "Welcome Back" (30 بكسل وخط عريض)
  TextStyle get displayMedium => _base.copyWith(
        fontSize: 30,
        fontWeight: FontWeight.bold,
        letterSpacing: 2,
        height: 1.25,
      );

  @override
  /// مضبوط وموجه لعنوان صفحة التسجيل "Create Account" (28 بكسل، FontWeight.w900، واللون الأصلي الداكن)
  TextStyle get displaySmall => _base.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w900,
        letterSpacing: -0.5,
<<<<<<< HEAD
        height: 1.35,
=======
        height: 1.25,
        color: AppColors.legacyDarkText, // الربط المباشر مع الهوية الأصلية لحماية التصميم
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d
      );

  // ==========================================================
  // 📰 Headlines (العناوين الفرعية للمقاطع)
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
        height: 1.3,
      );

  // ==========================================================
  // 🏷️ Titles (نصوص التبويبات وعناوين الحقول العلوية)
  // ==========================================================

  @override
  TextStyle get titleLarge => _base.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.4,
      );

  @override
  /// موجه لنصوص أزرار التبويب العلوي (Sign In / Sign Up) بدقة 14 بكسل و وزن عريض وثابت
  TextStyle get titleMedium => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        height: 1.4,
        color: AppColors.legacyDarkText,
      );

  // ==========================================================
  // 📝 Body Styles (النصوص العامة الممتدة ونصوص المساعدة الفرعية)
  // ==========================================================

  @override
  TextStyle get bodyLarge => _base.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.2,
        height: 1.8,
      );

  @override
<<<<<<< HEAD
=======
  /// مضبوط بدقة ليطابق نصوص الشرح المساعدة مثل "Sign up to start your journey" (14 بكسل ولون متوسط متناسق)
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d
  TextStyle get bodyMedium => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 1.4,
<<<<<<< HEAD
=======
        color: AppColors.mediumText, // يستهلك كلاس الألوان الحديث مباشرة
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d
      );

  @override
  TextStyle get bodySmall => _base.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 1.3,
<<<<<<< HEAD
=======
        color: AppColors.mediumText,
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d
      );

  // ==========================================================
  // 🏷️ Labels (الملصقات والمؤشرات الصغيرة)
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
<<<<<<< HEAD
=======
        color: AppColors.mediumText,
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d
      );

  @override
  TextStyle get labelSmall => _base.copyWith(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        height: 1.3,
<<<<<<< HEAD
=======
        color: AppColors.lightText,
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d
      );

  // ==========================================================
  // ⌨️ Inputs (نصوص الكتابة والإرشاد داخل الحقول الموحدة)
  // ==========================================================

  @override
  /// يمثل نص المستخدم المكتوب داخل الحقل (مرفوع بدقة لـ 15 بكسل ليطابق الأصل)
  TextStyle get inputText => _base.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        height: 1.4,
        color: AppColors.darkText,
      );

  @override
  /// يمثل نص الـ Hint الإرشادي للحقل (مرفوع لـ 15 بكسل، وبوزن عادي، باللون الرمادي الفاتح الأصلي)
  TextStyle get hintText => _base.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.normal,
        color: AppColors.lightText, // يطابق الشفافية واللون المختار بدقة
        height: 1.4,
      );

  // ==========================================================
  // 🧱 Component Specific Styles (عناصر الواجهة المخصصة)
  // ==========================================================

  @override
  /// نص الزر الرئيسي "Sign Up" الممتد (16 بكسل، عريض جداً، ولون أبيض نقي فوق التدرج)
  TextStyle get button => _base.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppColors.surface, // أبيض نقي
        letterSpacing: 0.4,
      );

  @override
  /// نص روابط الانتقال السفلية القابلة للنقر مثل "Sign In" (14 بكسل، عريض، ومربوط بلون الهوية الفاخر الأصلي)
  TextStyle get link => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: AppColors.legacyPrimary, // يقرأ الأزرق الأصلي الحاد بدقة من ملف الألوان
      );

  @override
  TextStyle get divider => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.lightText,
      );

  @override
  TextStyle get error => _base.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.darkText,
      );
}