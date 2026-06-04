import 'package:flutter/material.dart';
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
    final cs = Theme.of(context).colorScheme;
    final screenWidth = MediaQuery.of(context).size.width;
    final tagWidth = isNone ? null : (screenWidth - 56 - 14) / 2;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: tagWidth,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          color: isSelected
              ? cs.primary.withValues(alpha: 0.07)
              : Theme.of(context).scaffoldBackgroundColor,
          borderRadius: AppRadius.smdRadius,
          border: Border.all(
            color: isSelected
                ? cs.primary
                : cs.outlineVariant,
            width: isSelected ? 2.0 : 1.5,
          ),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: AppTextStyles.instance.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
            color: isSelected
                ? cs.primary
                : cs.onSurface,
          ),
        ),
      ),
    );
  }
}
