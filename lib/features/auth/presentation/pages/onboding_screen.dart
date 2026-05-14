import 'package:flutter/material.dart';
import 'package:finalproject/shared/widgets/backgrounds/animated_background.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: AnimatedBackground(),
    );
  }
}