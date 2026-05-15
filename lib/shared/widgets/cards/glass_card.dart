import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/app_spacing.dart';

/// ==========================================================
/// Glass Card
/// بطاقة زجاجية بتأثير ضبابي وشفافية عالية، مبنية على نظام التصميم
/// ==========================================================
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius,
    this.backgroundColor,
    this.borderColor,
    this.borderWidth,
    this.blurSigmaX = 10,
    this.blurSigmaY = 10,
    this.boxShadow,
    this.enableBackdropFilter = true,
  });

  final Widget child;

  /// يمكن تجاوز الحشوة الافتراضية (الآتية من النظام)
  final EdgeInsetsGeometry? padding;

  /// يمكن تجاوز نصف القطر (الافتراضي من AppRadius.instance.card)
  final BorderRadius? borderRadius;

  /// لون خلفية البطاقة الزجاجية (الافتراضي mildBlue شفاف)
  final Color? backgroundColor;

  /// لون الحدود (الافتراضي أبيض شفاف)
  final Color? borderColor;

  /// سمك الحدود (الافتراضي 1.2)
  final double? borderWidth;

  /// شدة الضباب الأفقي (sigmaX)
  final double blurSigmaX;

  /// شدة الضباب العمودي (sigmaY)
  final double blurSigmaY;

  /// قائمة الظلال المخصصة (الافتراضي ظلال زجاجية ناعمة)
  final List<BoxShadow>? boxShadow;

  /// لتعطيل تأثير الـ BackdropFilter (في حال أردت بطاقة عادية)
  final bool enableBackdropFilter;

  // ==========================================================
  // Effective Values (من النظام أو من التجاوزات)
  // ==========================================================

  BorderRadius get _borderRadius => borderRadius ?? AppRadius.instance.card;

  EdgeInsetsGeometry get _padding => padding ?? AppSpacing.instance.cardPadding;

  Color get _backgroundColor =>
      backgroundColor ?? AppColors.mildBlue.withValues(alpha: 0.2);

  Border get _border {
    final color = borderColor ?? Colors.white.withValues(alpha: 0.15);
    final width = borderWidth ?? 1.2;
    return Border.all(color: color, width: width);
  }

  List<BoxShadow> get _shadows =>
      boxShadow ??
      [
        BoxShadow(
          color: AppColors.spineGlow.withValues(alpha: 0.08),
          blurRadius: 40,
          spreadRadius: 2,
          offset: const Offset(0, 10),
        ),
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.1),
          blurRadius: 60,
          spreadRadius: -5,
          offset: const Offset(0, 20),
        ),
      ];

  @override
  Widget build(BuildContext context) {
    Widget card = Container(
      padding: _padding,
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: _borderRadius,
        border: _border,
        boxShadow: _shadows,
      ),
      child: child,
    );

    if (enableBackdropFilter) {
      card = ClipRRect(
        borderRadius: _borderRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurSigmaX, sigmaY: blurSigmaY),
          child: card,
        ),
      );
    }

    return card;
  }
}

class PremiumGlassCard extends GlassCard {
  PremiumGlassCard({super.key, required Widget child})
    : super(
        blurSigmaX: 44,
        blurSigmaY: 44,
        backgroundColor: Colors.white.withValues(alpha: 0.26),
        borderColor: Colors.white.withValues(alpha: 0.68),
        borderWidth: 1,
        borderRadius: BorderRadius.circular(38),
        padding: EdgeInsets.zero,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF151A42).withValues(alpha: 0.18),
            blurRadius: 72,
            spreadRadius: -12,
            offset: const Offset(0, 34),
          ),
          BoxShadow(
            color: const Color(0xFF8F5BFF).withValues(alpha: 0.16),
            blurRadius: 46,
            spreadRadius: -10,
            offset: const Offset(-18, -10),
          ),
          BoxShadow(
            color: const Color(0xFF43C6FF).withValues(alpha: 0.16),
            blurRadius: 46,
            spreadRadius: -10,
            offset: const Offset(18, 10),
          ),
        ],
        child: child,
      );
}
