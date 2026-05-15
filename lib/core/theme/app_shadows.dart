import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_raduis.dart';

abstract class ShadowTokens {
  List<BoxShadow> get card;
  List<BoxShadow> get elevated;
  List<BoxShadow> get buttonGlow;
  List<BoxShadow> get input;

  BoxDecoration get glassOverlay;
}


class AppShadows implements ShadowTokens {

  AppShadows._();


  static final AppShadows instance = AppShadows._();


  @override
  List<BoxShadow> get card => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ];

  @override
  List<BoxShadow> get elevated => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.12),
          blurRadius: 30,
          offset: const Offset(0, 12),
        ),
      ];


  @override
  List<BoxShadow> get buttonGlow => [
        BoxShadow(
          color: AppColors.neonCyan.withValues(alpha: 0.35),
          blurRadius: 25,
          spreadRadius: 1,
          offset: const Offset(-4, 6),
        ),
        BoxShadow(
          color: AppColors.neonPurple.withValues(alpha: 0.25),
          blurRadius: 25,
          spreadRadius: 1,
          offset: const Offset(4, 6),
        ),
      ];


  @override
  List<BoxShadow> get input => [
        BoxShadow(
          color: AppColors.primaryBlue.withValues(alpha: 0.10),
          blurRadius: 15,
          offset: const Offset(0, 5),
        ),
      ];


  @override
  BoxDecoration get glassOverlay => BoxDecoration(
        color: AppColors.glassOverlayStart,
        backgroundBlendMode: BlendMode.overlay,
        borderRadius: AppRadius.instance.card,
      );



  BoxDecoration get primaryCard => BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.instance.card,
        boxShadow: card,
      );


  BoxDecoration get elevatedCard => BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.instance.card,
        boxShadow: elevated,
      );


  BoxDecoration get glassCard => BoxDecoration(
        color: AppColors.glassOverlayStart,
        borderRadius: AppRadius.instance.card,
        boxShadow: card,
        backgroundBlendMode: BlendMode.overlay,
      );


  List<BoxShadow> get spineGlow => [
    BoxShadow(
      color: AppColors.spineGlow.withValues(alpha: 0.42),
      blurRadius: 104,
      spreadRadius: 22,
    ),
    BoxShadow(
      color: AppColors.white.withValues(alpha: 0.34),
      blurRadius: 46,
      spreadRadius: -4,
    ),
  ];

  List<BoxShadow> get introButton => [
    BoxShadow(
      color: AppColors.primaryBlue.withValues(alpha: 0.36),
      blurRadius: 30,
      spreadRadius: -2,
      offset: const Offset(0, 14),
    ),
    BoxShadow(
      color: AppColors.white.withValues(alpha: 0.28),
      blurRadius: 14,
      offset: const Offset(0, -4),
    ),
  ];

  List<BoxShadow> get premiumGlass => [
    BoxShadow(
      color: AppColors.premiumShadowDark.withValues(alpha: 0.18),
      blurRadius: 72,
      spreadRadius: -12,
      offset: const Offset(0, 34),
    ),
    BoxShadow(
      color: AppColors.premiumShadowPurple.withValues(alpha: 0.16),
      blurRadius: 46,
      spreadRadius: -10,
      offset: const Offset(-18, -10),
    ),
    BoxShadow(
      color: AppColors.premiumShadowCyan.withValues(alpha: 0.16),
      blurRadius: 46,
      spreadRadius: -10,
      offset: const Offset(18, 10),
    ),
  ];

  BoxDecoration get glowButton => BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.buttonGradientStart,
            AppColors.buttonGradientEnd,
          ],
        ),
        borderRadius: AppRadius.instance.button,
        boxShadow: buttonGlow,
      );
}