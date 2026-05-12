import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppGradients {
  // Button Gradient
  static const buttonGradient = LinearGradient(
    colors: [AppColors.buttonGradientStart, AppColors.buttonGradientEnd],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  // Spine Glow Gradient
  static const spineGlowGradient = LinearGradient(
    colors: [AppColors.spineGlow, Color(0xFF3A7BD5)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // Circular Progress
  static const progressGradient = LinearGradient(
    colors: [Color(0xFF73A8F7), AppColors.primaryBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
