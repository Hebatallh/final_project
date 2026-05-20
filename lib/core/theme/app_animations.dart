import 'package:flutter/material.dart';

class AppAnimations {
  AppAnimations._();

  static const Duration fast = Duration(milliseconds: 150);
  static const Duration medium = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 600);
  static const Duration loading = Duration(milliseconds: 1800);

  static const Curve easeOut = Curves.easeOut;
  static const Curve easeInOut = Curves.easeInOut;
  static const Curve easeOutCubic = Curves.easeOutCubic;
  static const Curve easeInOutCubic = Curves.easeInOutCubic;
  static const Curve easeOutBack = Curves.easeOutBack;

  static const Cubic standardCurve = Cubic(0.4, 0, 0.2, 1);
  static const Cubic emphasizeCurve = Cubic(0.2, 0, 0, 1);

  static Curve get loadingCurve => easeInOutCubic;
  static Duration get loadingDuration => loading;

  static Duration pressScaleDuration = fast;
  static Curve pressScaleCurve = easeInOut;
}
