// import 'package:flutter/material.dart';

// class AppColors {
//   AppColors._();

//   static const Color primaryBlue = Color(0xFF4A8DF4);
//   static const Color primary = primaryBlue;
//   static const Color buttonGradientStart = Color(0xFF7CB6FF);
//   static const Color buttonGradientEnd = Color(0xFF4A8DF4);
//   static const Color spineGlow = Color(0xFF00E5FF);


//   static const Color black = Color(0xFF000000);

//   static const Color introBackground = Color(0xFFFFD7E8);
//   static const Color introSweepStart = Color(0xFFFF3FB7);
//   static const Color introSweepOrange = Color(0xFFFF9A45);
//   static const Color introSweepPeach = Color(0xFFFFD3B4);
//   static const Color introSweepPurple = Color(0xFF8C4DFF);
//   static const Color introSweepCyan = Color(0xFF20B9FF);
//   static const Color introGlowPink = Color(0x8CFF4FC8);
//   static const Color introGlowOrange = Color(0x85FFA24E);
//   static const Color introGlowPurple = Color(0x808A5CFF);
//   static const Color introGlowCyan = Color(0x8F28BCFF);
//   static const Color introOverlayPurple = Color(0xFF7B61FF);
//   static const Color introOverlayBlue = Color(0xFFEAF7FF);

//   static const Color white = Color(0xFFFFFFFF);
//   static const Color iceBackground = Color(0xFFF8FAFC);
//   static const Color darkText = Color(0xFF0F172A);
//   static const Color mediumGray = Color(0xFF64748B);
//   static const Color icon = Color(0xFF94A3B8);
//   static const Color inputFill = Color(0xFFF1F5F9);
//   static const Color border = Color(0xFFE2E8F0);
//   static const Color divider = Color(0xFFE2E8F0);

//   static const Color heatRed = Color(0xFFEF4444);
//   static const Color warningOrange = Color(0xFFF59E0B);

//   static const Color mildBlue = Color(0xFFBFDBFE);
//   static const Color glassOverlayStart = Color(0x1AFFFFFF);
//   static const Color glassOverlayEnd = Color(0x3DFFFFFF);
//   static const Color neonCyan = Color(0xFF00E5FF);
//   static const Color neonPurple = Color(0xFF7C4DFF);

//   static const Color glassDefaultBg = Color(0x33BFDBFE);
//   static const Color glassDefaultBorder = Color(0x26FFFFFF);

//   static const Color premiumGlassBg = Color(0x42FFFFFF);
//   static const Color premiumGlassBorder = Color(0xADFFFFFF);
//   static const Color premiumShadowDark = Color(0xFF151A42);
//   static const Color premiumShadowPurple = Color(0xFF8F5BFF);
//   static const Color premiumShadowCyan = Color(0xFF43C6FF);

// static const Color loadingDarkBlue = Color(0xFF003366);
// static const Color loadingMediumBlue = Color(0xFF005B96);
// static const Color loadingTextWhite = Color(0xFFFFFFFF);
// static const Color loadingTextLight = Color(0xCCFFFFFF);
// static const Color loadingTextFaint = Color(0x66FFFFFF);
// static const Color loadingProgressTrack = Color(0x3DFFFFFF); // حلقة التحميل الخلفية
// static const Color loadingProgressValue = Color(0xFFFFFFFF); // قيمة التحميل

// }


import 'package:flutter/material.dart';

abstract final class AppColors {
  AppColors._();

  // ==========================================
  // 🌟 Brand & Theme Colors (البنفسجي والنيون الحديث)
  // ==========================================
  static const Color primary = Color(0xFF5B5FEF);
  static const Color secondary = Color(0xFF7C4DFF);

  // ==========================================
  // 🔹 Legacy Brand Colors (الأزرق الأصلي لصفحة SignUp)
  // ==========================================
  static const Color legacyPrimary = Color(0xFF0091DA);     // 👈 لون رابط Sign In والشعار الأصلي
  static const Color legacySecondary = Color(0xFF00E5FF);   // 👈 الطرف الثاني لتدرج الزر القديم

  // ==========================================
  // ✨ Accent & Neon Glow
  // ==========================================
  static const Color accentBlue = Color(0xFF38BDF8);
  static const Color accentCyan = Color(0xFF22D3EE);

  // ==========================================
  // 🏠 Backgrounds & Surfaces
  // ==========================================
  static const Color background = Color(0xFFF8FAFF);         // الخلفية الهادئة المحدثة
  static const Color legacyBackground = Color(0xFFF8FAFC);   // 👈 الخلفية الأصلية لصفحة التسجيل
  static const Color surface = Color(0xFFFFFFFF);            // الأبيض النقي للبطاقات والتبويبات
  static const Color inputBackground = Color(0xFFF1F5F9);    // 👈 لون حاوية الحقول (TextField Container) الأصلي

  // ==========================================
  // 📝 Typography & Text Colors
  // ==========================================
  static const Color darkText = Color(0xFF0F172A);           // النص الداكن الحديث
  static const Color legacyDarkText = Color(0xFF1A1A1A);     // 👈 لون عنوان Create Account الأصلي
  static const Color mediumText = Color(0xFF475569);         // النصوص المتوسطة وشرح العناوين
  static const Color lightText = Color(0xFF94A3B8);          // نصوص الـ Hint Text داخل الحقول

  // ==========================================
  // 🎨 Icons & Borders
  // ==========================================
  static const Color mutedIcon = Color(0xFF64748B);          // الأيقونات الهادئة الأمامية
  static const Color inputSuffixIcon = Color(0xFF64748B);    // 👈 أيقونة العين الجانبية لإظهار كلمة المرور
  static const Color border = Color(0xFFE2E8F0);             // الحدود وخلفية الـ Toggle Tabs

  // ==========================================
  // 🔮 Glow & Translucent Effects (الألوان الفوسفورية بـ Alpha)
  // ==========================================
  static const Color glowPrimary = Color(0x665B5FEF);
  static const Color glowSecondary = Color(0x667C4DFF);
  static const Color glowBlue = Color(0x5538BDF8);

  static const Color success = Color(0xFF26A69A);
static const Color error = Color(0xFFEF5350);
static const Color intelGradStart = Color(0xFF1565C0);
static const Color gradTeal = Color(0xFF00BCD4);
static const Color gradCyan = Color(0xFF1976D2);
static const Color warning = Color(0xFFFFA726);


}