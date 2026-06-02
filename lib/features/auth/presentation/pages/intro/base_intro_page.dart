import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/core/theme/app_spacing.dart';

/// ==========================================================
/// Base Intro Page
/// قالب أساسي لكل شاشة من شاشات التعريف (Intro).
/// يرث منه كل صفحة لتوحيد التصميم.
/// ==========================================================
abstract class BaseIntroPage extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final VoidCallback? onNext;
  final VoidCallback? onSkip;

  const BaseIntroPage({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    this.onNext,
    this.onSkip,
  });

  /// الصورة أو الأيقونة المخصصة (يمكن تجاوزها في الصفحات الوارثة إذا كان لديك صورة)
  Widget buildIllustration() {
    return Icon(
      icon,
      size: 120,
      color: AppColors.primaryBlue,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 1. الرسم التوضيحي
          Expanded(
            flex: 4,
            child: Center(child: buildIllustration()),
          ),

          // 2. النصوص
          Expanded(
            flex: 3,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.instance.displayLarge.copyWith(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkText,
                  ),
                ),
                AppSpacing.instance.verticalMD,
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.instance.bodyLarge.copyWith(
                    color: AppColors.mediumGray,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}