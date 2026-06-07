// import 'package:flutter/material.dart';
// import 'app_colors.dart';

// class AppGradients {
//   AppGradients._();

//   // =========================================================
//   // 🔥 Primary Button Gradient
//   // =========================================================

//   static const LinearGradient buttonGradient = LinearGradient(
//     colors: [AppColors.buttonGradientStart, AppColors.buttonGradientEnd],
//     begin: Alignment.centerLeft,
//     end: Alignment.centerRight,
//   );

//   // =========================================================
//   // 🌌 Spine Glow Gradient
//   // =========================================================

//   static const LinearGradient spineGlowGradient = LinearGradient(
//     colors: [AppColors.spineGlow, AppColors.primaryBlue],
//     begin: Alignment.topCenter,
//     end: Alignment.bottomCenter,
//   );

//   // =========================================================
//   // 📊 Circular Progress Gradient
//   // =========================================================

//   static const LinearGradient circularProgressGradient = LinearGradient(
//     colors: [AppColors.mildBlue, AppColors.primaryBlue],
//     begin: Alignment.topLeft,
//     end: Alignment.bottomRight,
//   );

//   // =========================================================
//   // ❄️ Glass Overlay Gradient
//   // =========================================================

//   static const LinearGradient glassGradient = LinearGradient(
//     colors: [
//       AppColors.glassOverlayStart,
//       AppColors.glassOverlayEnd,
//     ],
//     begin: Alignment.topLeft,
//     end: Alignment.bottomRight,
//   );

//   // =========================================================
//   // 🌈 Intro Page Gradients
//   // =========================================================

//   static const SweepGradient introBackgroundSweep = SweepGradient(
//     center: Alignment.center,
//     colors: [
//       AppColors.introSweepStart,
//       AppColors.introSweepOrange,
//       AppColors.introSweepPeach,
//       AppColors.introSweepPurple,
//       AppColors.introSweepCyan,
//       AppColors.introSweepStart,
//     ],
//   );

//   static const LinearGradient introSpineFade = LinearGradient(
//     begin: Alignment.topCenter,
//     end: Alignment.bottomCenter,
//     colors: [AppColors.white, AppColors.white, Colors.transparent],
//     stops: [0, 0.9, 1],
//   );

//   static RadialGradient get introSpineGlow => RadialGradient(
//     colors: [
//       AppColors.spineGlow.withValues(alpha: 0.22),
//       AppColors.primaryBlue.withValues(alpha: 0.08),
//       Colors.transparent,
//     ],
//   );

//   static LinearGradient get introBackgroundOverlay => LinearGradient(
//     begin: Alignment.topRight,
//     end: Alignment.bottomLeft,
//     colors: [
//       AppColors.white.withValues(alpha: 0.38),
//       AppColors.white.withValues(alpha: 0.08),
//       AppColors.introOverlayPurple.withValues(alpha: 0.18),
//       AppColors.introOverlayBlue.withValues(alpha: 0.3),
//     ],
//     stops: [0, 0.34, 0.68, 1],
//   );

//   static LinearGradient get introGlassReflectionGradient => LinearGradient(
//     begin: Alignment.topLeft,
//     end: Alignment.bottomRight,
//     colors: [
//       AppColors.white.withValues(alpha: 0.58),
//       AppColors.white.withValues(alpha: 0.18),
//       AppColors.white.withValues(alpha: 0.07),
//     ],
//     stops: [0, 0.48, 1],
//   );

//   static LinearGradient get introGlassReflectionTop => LinearGradient(
//     begin: Alignment.topCenter,
//     end: Alignment.bottomCenter,
//     colors: [
//       AppColors.white.withValues(alpha: 0.64),
//       AppColors.white.withValues(alpha: 0),
//     ],
//   );

//   static LinearGradient get introGlassShimmer => LinearGradient(
//     colors: [
//       AppColors.white.withValues(alpha: 0),
//       AppColors.white.withValues(alpha: 0.9),
//       AppColors.white.withValues(alpha: 0),
//     ],
//   );

//   static const LinearGradient loadingBackgroundGradient = LinearGradient(
//     begin: Alignment.topCenter,
//     end: Alignment.bottomCenter,
//     colors: [
//       AppColors.loadingMediumBlue,
//       AppColors.loadingDarkBlue,
//     ],
//   );

//   // =========================================================
//   // 🌑 Loading Screen Dark Gradient (SpineAI Splash)
//   // =========================================================

//   static const LinearGradient loadingBackgroundGradientDark = LinearGradient(
//     begin: Alignment.topLeft,
//     end: Alignment.bottomRight,
//     colors: [
//       Color(0xFF04070F), // أسود مزرق عميق
//       Color(0xFF0A1628), // navy داكن
//       Color(0xFF110A2E), // indigo/violet داكن
//       Color(0xFF04070F), // أسود مزرق عميق
//     ],
//     stops: [0.0, 0.35, 0.65, 1.0],
//   );


// //   static const LinearGradient introBlueGradient = LinearGradient(
// //   begin: Alignment.topLeft,
// //   end: Alignment.bottomRight,
// //   colors: [
// //     Color(0xFF2196F3), // أزرق
// //     Color(0xFF00E5FF), // سماوي
// //   ],
// // );

// // static const LinearGradient introPurpleGradient = LinearGradient(
// //   begin: Alignment.topLeft,
// //   end: Alignment.bottomRight,
// //   colors: [
// //     Color(0xFF7C4DFF), // بنفسجي
// //     Color(0xFF448AFF), // أزرق فاتح
// //   ],
// // );

// static const LinearGradient introBlueGradient = LinearGradient(
//   begin: Alignment.topLeft,
//   end: Alignment.bottomRight,
//   colors: [Color(0xFF2196F3), Color(0xFF00E5FF)],
// );

// static const LinearGradient introCyanGradient = LinearGradient(
//   begin: Alignment.topLeft,
//   end: Alignment.bottomRight,
//   colors: [Color(0xFF00BCD4), Color(0xFF4DD0E1)],
// );

// static const LinearGradient introPurpleGradient = LinearGradient(
//   begin: Alignment.topLeft,
//   end: Alignment.bottomRight,
//   colors: [Color(0xFF9C27B0), Color(0xFF673AB7)],
// );
// }



import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppGradients {
  AppGradients._();

  /// التدرج الرئيسي للهوية البصرية
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      AppColors.legacyPrimary,
      AppColors.legacySecondary,
    ],
  );

  /// خلفيات صفحات المصادقة
  static const LinearGradient authBackground = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFF8FCFF),
      AppColors.background,
    ],
  );

  /// تأثير خفيف للبطاقات المميزة
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0x0D0091DA),
      Color(0x0D00E5FF),
    ],
  );

  static const LinearGradient sectionCardGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [AppColors.intelGradStart, AppColors.gradTeal],
);
}