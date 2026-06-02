import 'package:flutter/material.dart';

extension Responsive on BuildContext {
  double get sw => MediaQuery.of(this).size.width;
  double get sh => MediaQuery.of(this).size.height;
  double get _refW => 375;

  double sp(double size) => size * (sw / _refW);
  double wp(double percent) => sw * percent / 100;
  double hp(double percent) => sh * percent / 100;

  EdgeInsets get screenPadding => MediaQuery.of(this).padding;
  double get statusBarHeight => MediaQuery.of(this).padding.top;
  double get bottomBarHeight => MediaQuery.of(this).padding.bottom;
}

/// Material 3 style elevation presets
class Elevation {
  Elevation._();

  static List<BoxShadow> level0 = [];
  static List<BoxShadow> level1(Color surface, Color shadow) => [
    BoxShadow(color: shadow.withValues(alpha: 0.04), blurRadius: 4, offset: const Offset(0, 1)),
    BoxShadow(color: shadow.withValues(alpha: 0.03), blurRadius: 2, offset: const Offset(0, 1)),
  ];
  static List<BoxShadow> level2(Color surface, Color shadow) => [
    BoxShadow(color: shadow.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 2)),
    BoxShadow(color: shadow.withValues(alpha: 0.04), blurRadius: 4, offset: const Offset(0, 1)),
  ];
  static List<BoxShadow> level3(Color surface, Color shadow) => [
    BoxShadow(color: shadow.withValues(alpha: 0.08), blurRadius: 12, offset: const Offset(0, 4)),
    BoxShadow(color: shadow.withValues(alpha: 0.04), blurRadius: 4, offset: const Offset(0, 1)),
  ];
  static List<BoxShadow> level4(Color surface, Color shadow) => [
    BoxShadow(color: shadow.withValues(alpha: 0.10), blurRadius: 16, offset: const Offset(0, 6)),
    BoxShadow(color: shadow.withValues(alpha: 0.05), blurRadius: 6, offset: const Offset(0, 2)),
  ];
  static List<BoxShadow> level5(Color surface, Color shadow) => [
    BoxShadow(color: shadow.withValues(alpha: 0.12), blurRadius: 20, offset: const Offset(0, 8)),
    BoxShadow(color: shadow.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 2)),
  ];

  static List<BoxShadow> card(Color surface, Color shadow) => level3(surface, shadow);
  static List<BoxShadow> elevated(Color surface, Color shadow) => level4(surface, shadow);
  static List<BoxShadow> modal(Color surface, Color shadow) => level5(surface, shadow);
}

/// Material 3 surface tint by elevation (alpha multiplier)
class SurfaceTint {
  SurfaceTint._();
  static double level0 = 0.00;
  static double level1 = 0.05;
  static double level2 = 0.08;
  static double level3 = 0.11;
  static double level4 = 0.12;
  static double level5 = 0.14;
}

/// 4dp grid spacing constants
class Grid {
  Grid._();
  static const double none = 0;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}

/// Consistent border radius presets
class RadiusPreset {
  RadiusPreset._();
  static const double none = 0;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double pill = 100;
}
