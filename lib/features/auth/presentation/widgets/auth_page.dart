import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/shared/widgets/buttons/base_page.dart';

/// ==========================================================
/// Auth Page
/// قالب صفحات المصادقة (تسجيل الدخول، التسجيل...)
/// يرث BasePage ويوفر هيكلًا موحدًا مع خلفية متحركة وحشوة من النظام.
/// ==========================================================
abstract class AuthPage extends BasePage {
  const AuthPage({super.key});

  @override
  String get screenTitle => 'SpineAI';

  @override
  bool get hasAppBar => false;

  @override
  bool get useAnimationBackground => true;

  /// الحشوة الأفقية الافتراضية لصفحات المصادقة
  EdgeInsets get authPadding => EdgeInsets.symmetric(
        horizontal: AppSpacing.instance.lg,  // 24dp
        vertical: AppSpacing.instance.xxl,   // 48dp (قريبة من 40 السابقة)
      );

  Widget buildAuthBody(BuildContext context);

  @override
  Widget buildBody(BuildContext context) {
    return SingleChildScrollView(
      padding: authPadding,
      child: buildAuthBody(context),
    );
  }
}