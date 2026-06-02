// import 'package:flutter/material.dart';
// import 'package:finalproject/features/auth/presentation/widgets/onboarding_page_content.dart';
// import 'package:finalproject/features/auth/presentation/pages/recommendations_screen.dart';
// import 'package:finalproject/shared/widgets/page_indicator.dart';

// class OnboardingScreen extends StatefulWidget {
//   const OnboardingScreen({super.key});

//   @override
//   State<OnboardingScreen> createState() => _OnboardingScreenState();
// }

// class _OnboardingScreenState extends State<OnboardingScreen> {
//   final PageController _pageController = PageController();
//   int _currentPage = 0;

//   static const _pages = [
//     _PageData(
//       imagePath: 'assets/images/p1.png',
//       title: 'Analyze Your Posture',
//       subtitle:
//           'Get a detailed 3D analysis of your spine alignment using AI-powered scanning technology.',
//       buttonText: 'Next',
//     ),
//     _PageData(
//       imagePath: 'assets/images/p2.png',
//       title: 'Track Your Progress',
//       subtitle:
//           'Monitor your improvements over time with personalized insights and daily tracking.',
//       buttonText: 'Next',
//     ),
//     _PageData(
//       imagePath: 'assets/images/p3.png',
//       title: 'Achieve Your Goals',
//       subtitle:
//           'Follow customized exercise recommendations to improve your spinal health and posture.',
//       buttonText: 'Get Started',
//     ),
//   ];

//   void _onButtonPressed() {
//     if (_currentPage < _pages.length - 1) {
//       _pageController.nextPage(
//         duration: const Duration(milliseconds: 400),
//         curve: Curves.easeInOut,
//       );
//     } else {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const RecommendationsScreen()),
//       );
//     }
//   }

//   @override
//   void dispose() {
//     _pageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           PageView(
//             controller: _pageController,
//             onPageChanged: (page) => setState(() => _currentPage = page),
//             children: _pages.map((page) {
//               return OnboardingPageContent(
//                 imagePath: page.imagePath,
//                 title: page.title,
//                 subtitle: page.subtitle,
//                 buttonText: page.buttonText,
//                 onButtonPressed: _onButtonPressed,
//               );
//             }).toList(),
//           ),
//           Positioned(
//             bottom: 40,
//             left: 0,
//             right: 0,
//             child: Center(
//               child: PageIndicator(
//                 count: _pages.length,
//                 currentIndex: _currentPage,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _PageData {
//   final String imagePath;
//   final String title;
//   final String subtitle;
//   final String buttonText;

//   const _PageData({
//     required this.imagePath,
//     required this.title,
//     required this.subtitle,
//     required this.buttonText,
//   });
// }
