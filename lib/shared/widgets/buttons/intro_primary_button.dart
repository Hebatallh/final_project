// lib/shared/widgets/buttons/intro_primary_button.dart

import 'package:flutter/material.dart';

import 'app_bottom_nav.dart';

/// زر مخصص لشاشات الـ Intro / Onboarding.
/// يستخدم نفس تصميم الزر الأساسي مع تعطيل حالة التحميل.
class IntroPrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const IntroPrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return PrimaryButton(
      text: text,
      onPressed: onPressed,
      isLoading: false,
    );
  }
}