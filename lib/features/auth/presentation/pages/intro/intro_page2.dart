import 'package:flutter/material.dart';
import 'base_intro_page.dart';
import 'package:finalproject/core/theme/app_colors.dart';

class IntroPage2 extends BaseIntroPage {
  const IntroPage2({super.key})
      : super(
          title: 'Customized Recommendations',
          description: 'Receive personalized exercises and guidance for your specific spinal condition.',
          icon: Icons.fitness_center_outlined,
        );

  @override
  Widget buildIllustration() {
    return Container(
      padding: const EdgeInsets.all(20),
      height: 180,
      width: 180,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '82',
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryBlue,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Posture Score',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.mediumGray,
            ),
          ),
        ],
      ),
    );
  }
}