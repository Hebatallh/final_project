import 'package:flutter/material.dart';

class AppRadius {
  AppRadius._();

  // =========================
  // Radius Values
  // =========================
  static const double xs = 8.0;
  static const double sm = 12.0;
  static const double smd = 14.0; // تم إضافته ليتطابق مع حقول الإدخال وأزرار السوشيال ميديا (14)
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double full = 999.0;

  // =========================
  // BorderRadius
  // =========================
  static BorderRadius get xsRadius => BorderRadius.circular(xs);
  static BorderRadius get smRadius => BorderRadius.circular(sm);
  static BorderRadius get smdRadius => BorderRadius.circular(smd); // الـ Radius الخاص بـ 14.0
  static BorderRadius get mdRadius => BorderRadius.circular(md);
  static BorderRadius get lgRadius => BorderRadius.circular(lg);
  static BorderRadius get xlRadius => BorderRadius.circular(xl);
  static BorderRadius get fullRadius => BorderRadius.circular(full);
}