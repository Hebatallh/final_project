import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/text_styles.dart';

class FrequencyItemWidget extends StatelessWidget {
  final String title;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;

  const FrequencyItemWidget({
    super.key,
    required this.title,
    required this.description,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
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
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.instance.headlineMedium.copyWith(
                      color: isSelected
                          ? cs.primary
                          : cs.onSurface,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: AppTextStyles.instance.bodyLarge,
                  ),
                ],
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected
                    ? cs.primary
                    : Colors.transparent,
                border: Border.all(
                  color: isSelected
                      ? cs.primary
                      : cs.outlineVariant,
                  width: 2.5,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: CircleAvatar(
                        radius: 6,
                        backgroundColor: cs.onPrimary,
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
