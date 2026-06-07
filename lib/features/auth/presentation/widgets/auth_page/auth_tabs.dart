import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart';

class AuthTabs extends StatelessWidget {
  final int selectedIndex;
  final Function(int)? onChanged;

  const AuthTabs({
    super.key,
    this.selectedIndex = 0,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      height: 52,
      padding: const EdgeInsets.all(AppSpacing.xsValue),
      decoration: BoxDecoration(
        color: cs.outlineVariant.withValues(alpha: 0.6),
        borderRadius: AppRadius.mdRadius,
      ),
      child: Row(
        children: [
          _tab(context, "Sign In", 0),
          _tab(context, "Sign Up", 1),
        ],
      ),
    );
  }

  Widget _tab(BuildContext context, String text, int index) {
    final isSelected = selectedIndex == index;
    final cs = Theme.of(context).colorScheme;

    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged?.call(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? cs.surface : Colors.transparent,
            borderRadius: AppRadius.smRadius,
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: cs.shadow.withValues(alpha: 0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    )
                  ]
                : null,
          ),
          child: Text(
            text,
            style: AppTextStyles.instance.labelLarge.copyWith(
              color: isSelected ? cs.onSurface : cs.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}