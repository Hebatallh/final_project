import 'dart:ui';
import 'package:flutter/material.dart';

abstract class BasePage extends StatelessWidget {
  const BasePage({super.key});

  /// إعدادات الصفحة
  String get screenTitle => '';
  bool get isLoader => false;
  bool get useBackgroundGradient => true;
  String? get backgroundImagePath => 'assets/Backgrounds/spine_bg.png';
  double get backgroundImageOpacity => 0.15; // شفافية العمود الفقري

  Widget buildBody(BuildContext context);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC), // خلفية هادئة
      body: Stack(
        children: [
          // 1. الخلفية الأساسية (Blobs متداخلة وشفافة)
          Positioned.fill(
            child: Container(color: const Color(0xFFF8FAFC)),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                child: Stack(
                  children: [
                    Positioned(top: -50, right: -50, child: _glassBlob(const Color(0xFFE0E7FF), 250)),
                    Positioned(bottom: -50, left: -50, child: _glassBlob(const Color(0xFFE0F2FE), 300)),
                  ],
                ),
              ),
            ),
          ),

          // 2. العمود الفقري (يظهر كخلفية متدرجة شفافة)
          if (backgroundImagePath != null)
            Positioned(
              right: -50,
              top: 50,
              child: IgnorePointer(
                child: Opacity(
                  opacity: backgroundImageOpacity,
                  child: Image.asset(
                    backgroundImagePath!,
                    height: 500,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),

          // 3. المحتوى الرئيسي
          Positioned.fill(
            child: SafeArea(child: buildBody(context)),
          ),
        ],
      ),
    );
  }

  Widget _glassBlob(Color color, double size) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color.withOpacity(0.6)),
    );
  }
}