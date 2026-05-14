import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:rive/rive.dart' hide Image;
import 'package:finalproject/core/theme/app_spacing.dart';

/// ==========================================================
/// Animated Background
/// خلفية متحركة قابلة لإعادة الاستخدام في أي شاشة.
/// تجمع صورة + Rive + تأثير ضبابي.
/// ==========================================================
class AnimatedBackground extends StatelessWidget {
  const AnimatedBackground({
    super.key,
    this.riveAsset = 'assets/RiveAssets/shapes.riv',
    this.backgroundImage = 'assets/Backgrounds/Spline.png',
    this.blurSigmaX = 40,
    this.blurSigmaY = 40,
    this.backgroundBottomOffset,
    this.backgroundLeftOffset,
    this.backgroundWidthFactor = 1.8,
    this.showBackgroundImage = true,
    this.showRive = true,
    this.showBlur = true,
  });

  final String riveAsset;
  final String backgroundImage;
  final double blurSigmaX;
  final double blurSigmaY;
  final double? backgroundBottomOffset;
  final double? backgroundLeftOffset;
  final double backgroundWidthFactor;
  final bool showBackgroundImage;
  final bool showRive;
  final bool showBlur;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final bottomOffset = backgroundBottomOffset ?? AppSpacing.instance.xxl * 4;
        final leftOffset = backgroundLeftOffset ?? 80.0;

        return Stack(
          children: [
            if (showBackgroundImage)
              Positioned(
                bottom: bottomOffset,
                left: leftOffset,
                width: width * backgroundWidthFactor,
                child: Image.asset(
                  backgroundImage,
                  fit: BoxFit.cover,
                ),
              ),
            if (showRive)
              RiveAnimation.asset(
                riveAsset,
                fit: BoxFit.cover,
              ),
            if (showBlur)
              Positioned.fill(
                child: BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: blurSigmaX,
                    sigmaY: blurSigmaY,
                  ),
                  child: const SizedBox.expand(),
                ),
              ),
          ],
        );
      },
    );
  }
}