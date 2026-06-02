import 'package:flutter/material.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

class IntroPageModel {
  final String title;
  final String description;
  final String label;
  final IconData icon;
  final LinearGradient gradient;
  final LinearGradient backgroundGradient;
  final int pageIndex;

  IntroPageModel({
    required this.title,
    required this.description,
    required this.label,
    required this.icon,
    required this.gradient,
    required this.backgroundGradient,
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
          Color(0xFF1E88E5),
          Color(0xFF0D47A1),
        ],
      ),
      backgroundGradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFF8FCFF),
          Color(0xFFEAF6FF),
          Color(0xFFFFFFFF),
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
          Color(0xFF26C6DA),
          Color(0xFF00838F),
        ],
      ),
      backgroundGradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFF2FEFF),
          Color(0xFFE4FAFC),
          Color(0xFFFFFFFF),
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
          Color(0xFF29B6F6),
          Color(0xFF1565C0),
        ],
      ),
      backgroundGradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFF3FBFF),
          Color(0xFFE7F5FF),
          Color(0xFFFFFFFF),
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

  LinearGradient getBackgroundGradientByIndex(int index) {
    return getPageByIndex(index)?.backgroundGradient ??
        const LinearGradient(
          colors: [Colors.white, Colors.white],
        );
  }
}