import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/text_styles.dart';

class ConditionTagWidget extends StatelessWidget {
  final String label;
  final bool isSelected;
  final bool isNone;
  final VoidCallback onTap;

  const ConditionTagWidget({
    super.key,
    required this.label,
    required this.isSelected,
    required this.isNone,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final tagWidth = isNone ? null : (screenWidth - 48 - 10) / 2;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: tagWidth,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryBlue.withValues(alpha: 0.07)
              : AppColors.iceBackground,
          borderRadius: AppRadius.instance.medium,
          border: Border.all(
            color: isSelected
                ? AppColors.primaryBlue
                : AppColors.border,
            width: isSelected ? 2.0 : 1.5,
          ),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: AppTextStyles.instance.bodySmall.copyWith(
            fontWeight: FontWeight.w500,
            color: isSelected
                ? AppColors.primaryBlue
                : AppColors.darkText,
          ),
        ),
      ),
    );
  }
}
