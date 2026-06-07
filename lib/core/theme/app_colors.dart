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
  static const Color textPrimary = Color(0xFF0F172A);        // alias for darkText
  static const Color textSecondary = Color(0xFF475569);      // alias for mediumText
  static const Color textHint = Color(0xFF94A3B8);           // alias for lightText
  static const Color border = Color(0xFFE2E8F0);             // الحدود
  static const Color divider = Color(0xFFE2E8F0);
  static const Color inputSuffixIcon = Color(0xFF94A3B8);    // alias for lightText
  static const Color inputFill = Color(0xFFF1F5F9);          // alias for inputBackground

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


  // =========================
  // Navigation
  // =========================

  static const Color tabActive = primary;
  static const Color tabInactive = border;

  // =========================
  // Status Colors
  // =========================

  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);

  // ─── Premium Glass ──────────────────────────────────────
  static const Color premiumGlassBg = Color(0x42FFFFFF);
  static const Color premiumGlassBorder = Color(0xADFFFFFF);
  static const Color premiumShadowDark = Color(0xFF151A42);
  static const Color premiumShadowPurple = Color(0xFF8F5BFF);
  static const Color premiumShadowCyan = Color(0xFF43C6FF);

  // ─── Loading Screen ─────────────────────────────────────
  static const Color loadingDarkBlue = Color(0xFF003366);
  static const Color loadingMediumBlue = Color(0xFF005B96);
  static const Color loadingTextWhite = Color(0xFFFFFFFF);
  static const Color loadingTextLight = Color(0xCCFFFFFF);
  static const Color loadingTextFaint = Color(0x66FFFFFF);
  static const Color loadingProgressTrack = Color(0x3DFFFFFF);
  static const Color loadingProgressValue = Color(0xFFFFFFFF);
  static const Color loadingGlowBlue = Color(0xFF38BDF8);
  static const Color loadingGlowPurple = Color(0xFF7C3AED);

  // ─── Scan / Progress Tracking ──────────────────────────
  static const Color scanCyan = Color(0xFFBB86FC);
  static const Color scanViolet = Color(0xFF9B6FFF);
  static const Color scanMint = Color(0xFFE040FB);
  static const Color scanCardDark = Color(0xFF0E0E1E);
  static const Color scanLineBlue = Color(0xFF9B6FFF);
  static const Color scanIconBlue = Color(0xFFB388FF);
  static const Color scanCardSurface = Color(0xFF1A1A2E);
  static const Color scanProgressActive = Color(0xFFCF94FF);

  // ─── Personalization ────────────────────────────────────
  static const Color personalizationBg       = Color(0xFFF2F3F7);
  static const Color personalizationCard     = Color(0xFFFAFAFC);
  static const Color personalizationSelected = Color(0xFFEEF4FF);
  static const Color summaryCyan             = Color(0xFFD6F5F0);
  static const Color summaryBlue             = Color(0xFFE8F4FF);
  static const Color summaryTextBlue         = Color(0xFF1A4070);
  static const Color summaryLabelBlue        = Color(0xFF5580B0);
}

// ==========================================================
// Dark Mode Colors
// ==========================================================
class AppColorsDark {
  AppColorsDark._();

  static const Color primary = Color(0xFF4FC3F7);
  static const Color secondary = Color(0xFF00E5FF);

  static const Color textPrimary = Color(0xFFF0F0F0);
  static const Color textSecondary = Color(0xFFA0A0A0);
  static const Color textHint = Color(0xFF6B6B6B);

  static const Color background = Color(0xFF0D1117);
  static const Color surface = Color(0xFF161B22);
  static const Color inputFill = Color(0xFF1C2128);

  static const Color border = Color(0xFF30363D);
  static const Color divider = border;

  static const Color tabActive = primary;
  static const Color tabInactive = Color(0xFF475569);

  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);

  static const Color premiumGlassBg = Color(0x331E293B);
  static const Color premiumGlassBorder = Color(0x4AA0AEC0);
  static const Color premiumShadowDark = Color(0xFF000000);
  static const Color premiumShadowPurple = Color(0xFF4C1D95);
  static const Color premiumShadowCyan = Color(0xFF0E7490);

  static const Color loadingDarkBlue = Color(0xFF001A33);
  static const Color loadingMediumBlue = Color(0xFF003366);
  static const Color loadingTextWhite = Color(0xFFFFFFFF);
  static const Color loadingTextLight = Color(0xCCFFFFFF);
  static const Color loadingTextFaint = Color(0x66FFFFFF);
  static const Color loadingProgressTrack = Color(0x3DFFFFFF);
  static const Color loadingProgressValue = Color(0xFFFFFFFF);
  static const Color loadingGlowBlue = Color(0xFF38BDF8);
  static const Color loadingGlowPurple = Color(0xFF7C3AED);

  static const Color scanCyan = Color(0xFF9B6FFF);
  static const Color scanViolet = Color(0xFFBB86FC);
  static const Color scanMint = Color(0xFFCE93D8);
  static const Color scanCardDark = Color(0xFF0A0A14);
  static const Color scanLineBlue = Color(0xFF7C4DFF);
  static const Color scanIconBlue = Color(0xFF9B6FFF);
  static const Color scanCardSurface = Color(0xFF12122A);
  static const Color scanProgressActive = Color(0xFFB388FF);

  static const Color personalizationBg       = Color(0xFF1A1F2E);
  static const Color personalizationCard     = Color(0xFF252B3D);
  static const Color personalizationSelected = Color(0xFF1A2A4A);
  static const Color summaryCyan             = Color(0xFF1A3D3A);
  static const Color summaryBlue             = Color(0xFF1A2D4A);
  static const Color summaryTextBlue         = Color(0xFFA0C4F0);
  static const Color summaryLabelBlue        = Color(0xFF7A9FC0);
}
