import 'package:flutter/material.dart';
import 'base_intro_page.dart';
import 'package:finalproject/core/theme/app_colors.dart';

class IntroPage1 extends BaseIntroPage {
  const IntroPage1({super.key})
      : super(
          title: 'Smart Posture Analysis',
          description: 'AI-powered analysis of your spine alignment with detailed 3D visualization.',
          icon: Icons.medical_services_outlined,
        );

  @override
  Widget buildIllustration() {
    return Padding(
      padding: EdgeInsets.all(10.0),
      child: Image.asset(
        'assets/images/intro1.png',
        height: 200,
        width: 200,
        fit: BoxFit.contain,
      ),
    );
  }
}