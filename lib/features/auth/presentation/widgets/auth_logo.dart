import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/app_shadows.dart';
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
  BorderRadius get borderRadius => AppRadius.instance.card; // استخدام نصف قطر البطاقة (24) من النظام

  @override
  List<BoxShadow>? get shadows => AppShadows.instance.buttonGlow; // ظلال النيون الموحّدة
}