import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_gradients.dart';
import 'package:finalproject/core/theme/app_shadows.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/features/auth/presentation/pages/onboding_screen.dart';
import 'package:finalproject/shared/widgets/buttons/app_button.dart';
import 'package:finalproject/shared/widgets/buttons/base_page.dart';
import 'package:finalproject/shared/widgets/cards/glass_card.dart';

class IntroPage extends BasePage {
  const IntroPage({super.key});

  @override
  String get screenTitle => '';

  @override
  bool get hasAppBar => false;

  @override
  Color get backgroundColor => AppColors.introBackground;

  @override
  Widget buildBody(BuildContext context) {
    return const Stack(
      children: [
        Positioned.fill(child: _IntroBackground()),
        _IntroContent(),
      ],
    );
  }
}

class _IntroContent extends StatelessWidget {
  const _IntroContent();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: IntroTokens.screenPadding,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: IntroTokens.cardMaxWidth),
          child: PremiumGlassCard(
            child: _IntroGlassCardContent(
              imageHeight: IntroTokens.imageHeight(context),
            ),
          ),
        ),
      ),
    );
  }
}

class _IntroGlassCardContent extends StatelessWidget {
  const _IntroGlassCardContent({required this.imageHeight});

  final double imageHeight;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(child: _GlassReflection()),
        Padding(
          padding: IntroTokens.cardPadding,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                IntroTokens.title,
                textAlign: TextAlign.center,
                style: IntroTokens.titleStyle,
              ),
              const SizedBox(height: 13),
              Text(
                IntroTokens.subtitle,
                textAlign: TextAlign.center,
                style: IntroTokens.subtitleStyle,
              ),
              AppSpacing.instance.verticalLG,
              _SpineImage(height: imageHeight),
              const SizedBox(height: 25),
              AppButton(
                text: IntroTokens.buttonText,
                size: AppButtonSize.large,
                height: 58,
                gradientOverride: AppGradients.buttonGradient,
                shadowOverride: IntroTokens.buttonShadows,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const OnboardingScreen(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SpineImage extends StatelessWidget {
  const _SpineImage({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 242,
            height: 242,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppGradients.introSpineGlow,
              boxShadow: IntroTokens.spineGlowShadows,
            ),
          ),
          ShaderMask(
            shaderCallback: (bounds) {
              return AppGradients.introSpineFade.createShader(bounds);
            },
            blendMode: BlendMode.dstIn,
            child: Image.asset(
              'assets/images/photo.png',
              fit: BoxFit.contain,
              height: height,
            ),
          ),
        ],
      ),
    );
  }
}

class _GlassReflection extends StatelessWidget {
  const _GlassReflection();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: AppGradients.introGlassReflectionGradient,
          ),
          child: const SizedBox.expand(),
        ),
        Align(
          alignment: Alignment.topCenter,
          child: Container(
            height: 130,
            decoration: BoxDecoration(
              gradient: AppGradients.introGlassReflectionTop,
            ),
          ),
        ),
        Positioned(
          top: 16,
          left: 18,
          right: 18,
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: AppGradients.introGlassShimmer,
            ),
          ),
        ),
      ],
    );
  }
}

class _IntroBackground extends StatelessWidget {
  const _IntroBackground();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: AppGradients.introBackgroundSweep,
          ),
          child: SizedBox.expand(),
        ),
        ImageFiltered(
          imageFilter: ImageFilter.blur(sigmaX: 48, sigmaY: 48),
          child: const Stack(
            children: [
              _GradientLight(
                alignment: Alignment(-0.9, -0.72),
                size: 270,
                color: AppColors.introGlowPink,
              ),
              _GradientLight(
                alignment: Alignment(0.88, -0.46),
                size: 310,
                color: AppColors.introGlowOrange,
              ),
              _GradientLight(
                alignment: Alignment(-0.55, 0.42),
                size: 330,
                color: AppColors.introGlowPurple,
              ),
              _GradientLight(
                alignment: Alignment(0.8, 0.74),
                size: 320,
                color: AppColors.introGlowCyan,
              ),
            ],
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: AppGradients.introBackgroundOverlay,
          ),
          child: const SizedBox.expand(),
        ),
      ],
    );
  }
}

class _GradientLight extends StatelessWidget {
  const _GradientLight({
    required this.alignment,
    required this.size,
    required this.color,
  });

  final Alignment alignment;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      ),
    );
  }
}

class IntroTokens {
  const IntroTokens._();

  static const title = 'Improve Your Posture with AI';
  static const subtitle =
      'Unlock a healthier, more aligned you with advanced body scanning.';
  static const buttonText = 'Start My Journey';
  static const cardMaxWidth = 390.0;
  static const screenPadding = EdgeInsets.symmetric(
    horizontal: 20,
    vertical: 22,
  );
  static const cardPadding = EdgeInsets.fromLTRB(24, 31, 24, 24);

  static TextStyle get titleStyle => AppTextStyles.instance.introTitle;

  static TextStyle get subtitleStyle => AppTextStyles.instance.introSubtitle;

  static double imageHeight(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    return (screenHeight * 0.34).clamp(235.0, 360.0).toDouble();
  }

  static List<BoxShadow> get spineGlowShadows => AppShadows.instance.spineGlow;

  static List<BoxShadow> get buttonShadows => AppShadows.instance.introButton;
}
