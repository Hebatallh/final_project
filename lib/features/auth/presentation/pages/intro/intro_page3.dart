import 'package:flutter/material.dart';
import 'base_intro_page.dart';
import 'package:finalproject/core/theme/app_colors.dart';

class IntroPage3 extends BaseIntroPage {
  const IntroPage3({super.key})
      : super(
          title: 'Track Your Progress',
          description: 'Monitor your weekly improvement with detailed charts and health metrics.',
          icon: Icons.show_chart_outlined,
        );

  @override
  Widget buildIllustration() {
    return Container(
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(
          5,
          (index) => Container(
            width: 12,
            height: 40 + (index * 10),
            decoration: BoxDecoration(
              color: AppColors.primaryBlue,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
      ),
    );
  }
}