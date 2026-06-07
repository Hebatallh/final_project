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

  static const Color intelGradStart = Color(0xFF1565C0);
  static const Color gradTeal = Color(0xFF00BCD4);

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
  static const Color scanSuccessBg = Color(0xFFC8E6C9);
  static const Color scanSuccessIcon = Color(0xFF388E3C);
  static const Color scanHintGrey = Color(0xFF757575);
  static const Color scanButtonBlue = Color(0xFF1E88E5);
  static const Color scanGrey500 = Color(0xFF9E9E9E);
  static const Color scanGrey700 = Color(0xFF616161);
  static const Color scanGrey200 = Color(0xFFEEEEEE);
  static const Color scanGrey300 = Color(0xFFE0E0E0);
  static const Color scanGrey50 = Color(0xFFFAFAFA);
  static const Color scanBlueLight = Color(0xFFE3F2FD);
  static const Color scanBlueMid = Color(0xFFBBDEFB);
  static const Color scanBlueBorder = Color(0xFF90CAF9);
  static const Color scanGreen = Color(0xFF4CAF50);
  static const Color scanGreen200 = Color(0xFFA5D6A7);
  static const Color scanGreen600 = Color(0xFF43A047);
  static const Color scanRed = Color(0xFFF44336);
  static const Color scanRed200 = Color(0xFFEF9A9A);
  static const Color scanRed600 = Color(0xFFE53935);
  static const Color scanRed700 = Color(0xFFD32F2F);
  static const Color scanRed800 = Color(0xFFC62828);
  static const Color scanGreen800 = Color(0xFF2E7D32);
  static const Color pureBlack = Color(0xFF000000);
  static const Color pureWhite70 = Color(0xB3FFFFFF);
  static const Color pureWhite54 = Color(0x8AFFFFFF);
  static const Color pureWhite38 = Color(0x61FFFFFF);
  static const Color pureWhite30 = Color(0x4DFFFFFF);
  static const Color pureWhite24 = Color(0x3DFFFFFF);
  static const Color pureWhite15 = Color(0x26FFFFFF);
  static const Color pureWhite12 = Color(0x1FFFFFFF);
  static const Color pureWhite10 = Color(0x1AFFFFFF);
  static const Color pureWhite05 = Color(0x0DFFFFFF);
  static const Color pureBlack54 = Color(0x8A000000);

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
