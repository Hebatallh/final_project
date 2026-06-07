import 'package:flutter/material.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

class IntroPageModel {
  final String title;
  final String description;
  final String label;
  final IconData icon;
  final LinearGradient gradient;
  final int pageIndex;

  IntroPageModel({
    required this.title,
    required this.description,
    required this.label,
    required this.icon,
    required this.gradient,
    required this.pageIndex,
  });
}

class IntroPageRepository {
  static final IntroPageRepository _instance =
      IntroPageRepository._internal();

  factory IntroPageRepository() {
    return _instance;
  }

  IntroPageRepository._internal();

  final List<IntroPageModel> _pages = [
    // Page 1
    IntroPageModel(
      title: 'Smart AI Spine Analysis',
      description:
          'Upload your X-ray or MRI scan and receive AI-powered insights about your spinal condition within seconds.',
      label: 'Powered by AI',
      icon: Symbols.neurology,
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFBB86FC),
          Color(0xFF7C4DFF),
        ],
      ),
      pageIndex: 0,
    ),

    // Page 2
    IntroPageModel(
      title: 'Clinically Trusted',
      description:
          'Built with medical expertise and validated using thousands of real clinical cases for dependable results.',
      label: 'Expert Approved',
      icon: Symbols.verified_user,
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF9B6FFF),
          Color(0xFF6B3FFF),
        ],
      ),
      pageIndex: 1,
    ),

    // Page 3
    IntroPageModel(
      title: 'Follow Your Recovery',
      description:
          'Track changes in your spinal health, access personalized recommendations, and stay informed every step of the way.',
      label: 'Stay on Track',
      icon: Symbols.trending_up,
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFCE93D8),
          Color(0xFF7B61FF),
        ],
      ),
      pageIndex: 2,
    ),
  ];

  List<IntroPageModel> getAllPages() => _pages;

  IntroPageModel? getPageByIndex(int index) {
    if (index >= 0 && index < _pages.length) {
      return _pages[index];
    }
    return null;
  }

  int getTotalPages() => _pages.length;

  LinearGradient getGradientByIndex(int index) {
    return getPageByIndex(index)?.gradient ??
        const LinearGradient(
          colors: [Colors.grey, Colors.grey],
        );
  }

}