import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/shared/widgets/buttons/base_page.dart';

/// ==========================================================
/// Auth Page
/// Base layout for authentication screens
/// ==========================================================
abstract class AuthPage extends BasePage {
  const AuthPage({super.key});

  @override
  String get screenTitle => 'SpineAI';

  @override
  bool get hasAppBar => false;

  /// Soft medical gradient
  @override
  bool get useBackgroundGradient => true;

  /// Subtle spine background
  @override
  String? get backgroundImagePath =>
      'assets/Backgrounds/spine_bg.png';

  /// Standard auth page padding
  EdgeInsets get authPadding => EdgeInsets.symmetric(
        horizontal: AppSpacing.instance.lg,
        vertical: AppSpacing.instance.xxl,
      );

  /// Main auth page content
  Widget buildAuthBody(BuildContext context);

  @override
  Widget buildBody(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: authPadding,
        child: buildAuthBody(context),
      ),
    );
  }
}