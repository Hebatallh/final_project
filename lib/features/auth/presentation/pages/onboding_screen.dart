//

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:rive/rive.dart' show RiveAnimation;

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Positioned(
            bottom: 200,
            left: 80,
            width: size.width * 1.8,
            child: Image.asset(
              "assets/Backgrounds/Spline.png",
              fit: BoxFit.cover,
            ),
          ),

          // Rive Animation Layer
          const RiveAnimation.asset(
            "assets/RiveAssets/shapes.riv",
            fit: BoxFit.cover,
          ),

          // Blur Overlay (soft depth effect)
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
              child: const SizedBox.expand(),
            ),
          ),
        ],
      ),
    );
  }
}
