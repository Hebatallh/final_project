// abstract class IconTokens {
//   double get small;
//   double get medium;
//   double get large;
//   double get active;
//   double get inactive;
// }

// class AppIconStyles implements IconTokens {
//   AppIconStyles._();
//   static final AppIconStyles instance = AppIconStyles._();

//   @override
//   double get small => 16;

//   @override
//   double get medium => 20;

//   @override
//   double get large => 28;

//   @override
//   double get active => 26;

//   @override
//   double get inactive => 22;
// }


import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppIconStyle {
  AppIconStyle._();

  static final AppIconStyle instance = AppIconStyle._();

  // =========================
  // Sizes (Design System)
  // =========================
  static const double xs = 16;
  static const double sm = 20;
  static const double md = 24;
  static const double lg = 28;
  static const double xl = 32;
  static const double xxl = 40;

  // =========================
  // Colors (Semantic)
  // =========================
  Color get primary => AppColors.primary;
  Color get secondary => AppColors.lightText;
  Color get muted => AppColors.inputSuffixIcon;
  Color get disabled => AppColors.border;
  Color get inverse => Colors.white;
  Color get success => Colors.green;
  Color get error => Colors.redAccent;

  // =========================
  // Base Icons
  // =========================
  Icon small(IconData icon, {Color? color}) {
    return Icon(icon, size: sm, color: color ?? secondary);
  }

  Icon medium(IconData icon, {Color? color}) {
    return Icon(icon, size: md, color: color ?? secondary);
  }

  Icon large(IconData icon, {Color? color}) {
    return Icon(icon, size: lg, color: color ?? primary);
  }

  Icon extraLarge(IconData icon, {Color? color}) {
    return Icon(icon, size: xl, color: color ?? primary);
  }

  // =========================
  // Auth Icons (Unified Style)
  // =========================

  Icon email() {
    return Icon(
      Icons.email_outlined,
      size: 22,
      color: muted,
    );
  }

  Icon password() {
    return Icon(
      Icons.lock_outline,
      size: 22,
      color: muted,
    );
  }

  Icon visibility() {
    return Icon(
      Icons.visibility_outlined,
      size: 22,
      color: muted,
    );
  }

  Icon visibilityOff() {
    return Icon(
      Icons.visibility_off_outlined,
      size: 22,
      color: muted,
    );
  }

  // =========================
  // Status Icons
  // =========================

  Icon successIcon({double size = 40}) {
    return Icon(
      Icons.check_circle_rounded,
      size: size,
      color: success,
    );
  }

  Icon errorIcon({double size = 40}) {
    return Icon(
      Icons.error_rounded,
      size: size,
      color: error,
    );
  }

  Icon emailVerified({double size = 40}) {
    return Icon(
      Icons.mark_email_read_rounded,
      size: size,
      color: primary,
    );
  }

  Icon loading({double size = 40}) {
    return Icon(
      Icons.hourglass_top_rounded,
      size: size,
      color: primary,
    );
  }

 
Icon authPrefix(IconData icon) {
  return Icon(
    icon,
    size: 22,
    color: muted,
  );
} 

Icon authVisibility(IconData icon) {
  return Icon(
    icon,
    size: 22,
    color: muted,
  );
}
}