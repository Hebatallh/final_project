import 'package:flutter/material.dart';
import 'base_intro_page.dart';
import 'package:finalproject/core/theme/app_colors.dart';

class IntroPage4 extends BaseIntroPage {
  const IntroPage4({super.key})
      : super(
          title: 'Challenges & Goals',
          description: 'Set personal goals and join health challenges to stay motivated every day.',
          icon: Icons.emoji_events_outlined,
        );

  @override
  Widget buildIllustration() {
    return Padding(
      padding: EdgeInsets.all(10.0),
      child: Image.asset(
        'assets/images/intro4.png',
        height: 200,
        width: 200,
        fit: BoxFit.contain,
      ),
    );
  }
}