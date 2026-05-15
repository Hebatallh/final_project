import 'dart:ui';

import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_gradients.dart';
import 'package:finalproject/shared/widgets/buttons/app_button.dart';
import 'package:finalproject/shared/widgets/buttons/base_page.dart';
import 'package:finalproject/shared/widgets/cards/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class IntroPage extends BasePage {
  const IntroPage({super.key});

  @override
  String get screenTitle => '';

  @override
  bool get hasAppBar => false;

  @override
  Color get backgroundColor => const Color(0xFFFFD7E8);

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
              const SizedBox(height: 24),
              _SpineImage(height: imageHeight),
              const SizedBox(height: 25),
              AppButton(
                text: IntroTokens.buttonText,
                size: AppButtonSize.large,
                height: 58,
                gradientOverride: AppGradients.buttonGradient,
                shadowOverride: IntroTokens.buttonShadows,
                onTap: () {},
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
              gradient: RadialGradient(
                colors: [
                  AppColors.spineGlow.withValues(alpha: 0.22),
                  AppColors.primaryBlue.withValues(alpha: 0.08),
                  Colors.white.withValues(alpha: 0),
                ],
              ),
              boxShadow: IntroTokens.spineGlowShadows,
            ),
          ),
          ShaderMask(
            shaderCallback: (bounds) {
              return const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.white, Colors.white, Colors.transparent],
                stops: [0, 0.9, 1],
              ).createShader(bounds);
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
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withValues(alpha: 0.58),
                Colors.white.withValues(alpha: 0.18),
                Colors.white.withValues(alpha: 0.07),
              ],
              stops: const [0, 0.48, 1],
            ),
          ),
          child: const SizedBox.expand(),
        ),
        Align(
          alignment: Alignment.topCenter,
          child: Container(
            height: 130,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withValues(alpha: 0.64),
                  Colors.white.withValues(alpha: 0),
                ],
              ),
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
              gradient: LinearGradient(
                colors: [
                  Colors.white.withValues(alpha: 0),
                  Colors.white.withValues(alpha: 0.9),
                  Colors.white.withValues(alpha: 0),
                ],
              ),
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
            gradient: SweepGradient(
              center: Alignment.center,
              colors: [
                Color(0xFFFF3FB7),
                Color(0xFFFF9A45),
                Color(0xFFFFD3B4),
                Color(0xFF8C4DFF),
                Color(0xFF20B9FF),
                Color(0xFFFF3FB7),
              ],
            ),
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
                color: Color(0x8CFF4FC8),
              ),
              _GradientLight(
                alignment: Alignment(0.88, -0.46),
                size: 310,
                color: Color(0x85FFA24E),
              ),
              _GradientLight(
                alignment: Alignment(-0.55, 0.42),
                size: 330,
                color: Color(0x808A5CFF),
              ),
              _GradientLight(
                alignment: Alignment(0.8, 0.74),
                size: 320,
                color: Color(0x8F28BCFF),
              ),
            ],
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: [
                Colors.white.withValues(alpha: 0.38),
                Colors.white.withValues(alpha: 0.08),
                const Color(0xFF7B61FF).withValues(alpha: 0.18),
                const Color(0xFFEAF7FF).withValues(alpha: 0.3),
              ],
              stops: const [0, 0.34, 0.68, 1],
            ),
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

  static TextStyle get titleStyle => GoogleFonts.poppins(
    color: Colors.black,
    fontSize: 34,
    height: 1.05,
    letterSpacing: 0,
    fontWeight: FontWeight.w700,
  );

  static TextStyle get subtitleStyle => GoogleFonts.poppins(
    color: Colors.black.withValues(alpha: 0.56),
    fontSize: 14.8,
    height: 1.52,
    letterSpacing: 0,
    fontWeight: FontWeight.w400,
  );

  static double imageHeight(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    return (screenHeight * 0.34).clamp(235.0, 360.0).toDouble();
  }

  static List<BoxShadow> get spineGlowShadows => [
    BoxShadow(
      color: AppColors.spineGlow.withValues(alpha: 0.42),
      blurRadius: 104,
      spreadRadius: 22,
    ),
    BoxShadow(
      color: Colors.white.withValues(alpha: 0.34),
      blurRadius: 46,
      spreadRadius: -4,
    ),
  ];

  static List<BoxShadow> get buttonShadows => [
    BoxShadow(
      color: AppColors.primaryBlue.withValues(alpha: 0.36),
      blurRadius: 30,
      spreadRadius: -2,
      offset: const Offset(0, 14),
    ),
    BoxShadow(
      color: Colors.white.withValues(alpha: 0.28),
      blurRadius: 14,
      offset: const Offset(0, -4),
    ),
  ];
}
