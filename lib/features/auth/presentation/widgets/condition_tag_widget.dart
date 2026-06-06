import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/text_styles.dart';

class ConditionTagWidget extends StatelessWidget {
  final String label;
  final bool isSelected;
  final bool isNone;
  final VoidCallback onTap;
  final double? borderRadius;
  final Gradient? activeGradient;
  final bool showBorder;
  final bool shrinkWrap;
  final EdgeInsetsGeometry? padding;
  final Color? activeTextColor;
  final Color? inactiveTextColor;
  final Color? inactiveBackgroundColor;

  const ConditionTagWidget({
    super.key,
    required this.label,
    required this.isSelected,
    required this.isNone,
    required this.onTap,
    this.borderRadius,
    this.activeGradient,
    this.showBorder = true,
    this.shrinkWrap = false,
    this.padding,
    this.activeTextColor,
    this.inactiveTextColor,
    this.inactiveBackgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final screenWidth = MediaQuery.of(context).size.width;
    final tagWidth = shrinkWrap ? null : (isNone ? null : (screenWidth - 56 - 14) / 2);
    final double effectiveRadius = borderRadius ?? AppRadius.smd;
    final effectivePadding = padding ?? const EdgeInsets.symmetric(horizontal: 20, vertical: 18);
    final useGradient = isSelected && activeGradient != null;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: tagWidth,
        padding: effectivePadding,
        decoration: BoxDecoration(
          gradient: useGradient ? activeGradient : null,
          color: useGradient
              ? null
              : (isSelected
                  ? cs.primary.withValues(alpha: 0.07)
                  : (inactiveBackgroundColor ?? Theme.of(context).scaffoldBackgroundColor)),
          borderRadius: BorderRadius.circular(effectiveRadius),
          border: showBorder && !useGradient
              ? Border.all(
                  color: isSelected ? cs.primary : cs.outlineVariant,
                  width: isSelected ? 2.0 : 1.5,
                )
              : null,
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: AppTextStyles.instance.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
            color: isSelected
                ? (activeTextColor ?? cs.primary)
                : (inactiveTextColor ?? cs.onSurface),
          ),
        ),
      ),
    );
  }
}
