import 'package:flutter/material.dart';
import 'base/base_logo.dart';

/// ==========================================================
/// Auth Logo
/// شعار التطبيق المستخدم في صفحات المصادقة،
/// يرث BaseLogo ويستخدم نظام التصميم المركزي.
/// ==========================================================
class AuthLogo extends BaseLogo {
  const AuthLogo({super.key, super.height = 130, super.width = 130});

  @override
  String get imagePath => "assets/images/sticker.png";

  @override
  BoxShape get shape => BoxShape.circle;

  @override
  double get shadowIntensity => 1;

  @override
  List<BoxShadow>? get shadows => [
    BoxShadow(
      color: Colors.white.withValues(alpha: 0.85),
      blurRadius: 42,
      spreadRadius: 8,
    ),
  ];
}
