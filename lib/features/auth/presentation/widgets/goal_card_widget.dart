import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart';

class GoalCardWidget extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String name;
  final bool isSelected;
  final VoidCallback onTap;

  const GoalCardWidget({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.name,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: isSelected
              ? cs.primary.withValues(alpha: 0.07)
              : Theme.of(context).scaffoldBackgroundColor,
          borderRadius: AppRadius.lgRadius,
          border: Border.all(
            color: isSelected
                ? cs.primary
                : cs.outlineVariant,
            width: isSelected ? 2.0 : 1.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: iconBg,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 32),
            ),
            AppSpacing.instance.verticalMD,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                name,
                textAlign: TextAlign.center,
                style: AppTextStyles.instance.titleLarge.copyWith(
                  fontWeight: FontWeight.w600,
                  color: isSelected
                      ? cs.primary
                      : cs.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
