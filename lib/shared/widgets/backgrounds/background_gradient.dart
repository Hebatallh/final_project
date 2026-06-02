import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_gradients.dart';

class BackgroundGradient extends StatelessWidget {
  final Widget child;
  final Gradient? gradient;
  final bool useSafeArea;

  const BackgroundGradient({
    super.key,
    required this.child,
    this.gradient,
    this.useSafeArea = true,
  });

  @override
  Widget build(BuildContext context) {
    // إذا كان خيار الـ SafeArea مفعلاً، نقوم بحماية الأبناء (الـ child) فقط وليس الخلفية بأكملها
    final Widget mainContent = useSafeArea ? SafeArea(child: child) : child;

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: gradient ?? AppGradients.authBackground,
      ),
      child: mainContent, // هنا تم تمرير المحتوى المحمي بالـ SafeArea داخل الخلفية الممتدة
    );
  }
}