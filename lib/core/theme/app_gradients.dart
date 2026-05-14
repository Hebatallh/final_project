import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppGradients {
  AppGradients._();

  // =========================================================
  // 🔥 Primary Button Gradient
  // =========================================================

  static const LinearGradient buttonGradient = LinearGradient(
    colors: [AppColors.buttonGradientStart, AppColors.buttonGradientEnd],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  // =========================================================
  // 🌌 Spine Glow Gradient
  // =========================================================

  static const LinearGradient spineGlowGradient = LinearGradient(
    colors: [AppColors.spineGlow, AppColors.primaryBlue],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // =========================================================
  // 📊 Circular Progress Gradient
  // =========================================================

  static const LinearGradient circularProgressGradient = LinearGradient(
    colors: [AppColors.mildBlue, AppColors.primaryBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // =========================================================
  // ❄️ Glass Overlay Gradient
  // =========================================================

  static const LinearGradient glassGradient = LinearGradient(
    colors: [
      AppColors.glassOverlayStart,
      AppColors.glassOverlayEnd,
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
