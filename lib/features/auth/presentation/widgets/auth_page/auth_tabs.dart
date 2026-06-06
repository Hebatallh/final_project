import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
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
      padding: const EdgeInsets.all(4),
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
            borderRadius: BorderRadius.circular(12),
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
<<<<<<< HEAD
              color: isSelected ? cs.onSurface : cs.onSurfaceVariant,
=======
              color: isSelected
                  ? AppColors.darkText // الأسود الداكن المعتمد للهوية
                  : AppColors.mediumText, // الرمادي الفرعي للحالات غير النشطة
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d
            ),
          ),
        ),
      ),
    );
  }
}