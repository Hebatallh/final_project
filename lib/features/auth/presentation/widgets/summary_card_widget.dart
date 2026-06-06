import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/text_styles.dart';

class SummaryCardWidget extends StatelessWidget {
  final String? summaryText;
  final Widget? child;
  final Gradient? gradient;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;

  const SummaryCardWidget({
    super.key,
    this.summaryText,
    this.child,
    this.gradient,
    this.padding,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Widget body;
    if (child != null) {
      body = child!;
    } else {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your personalized plan:',
            style: AppTextStyles.instance.bodyMedium.copyWith(
              color: isDark ? AppColorsDark.summaryLabelBlue : AppColors.summaryLabelBlue,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            summaryText ?? '',
            style: AppTextStyles.instance.bodyMedium.copyWith(
              color: isDark ? AppColorsDark.summaryTextBlue : AppColors.summaryTextBlue,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ],
      );
    }

    final bool useFallbackGradient = child == null && gradient == null;
    final Gradient? effectiveGradient = gradient ?? (useFallbackGradient
        ? LinearGradient(
            colors: [
              isDark ? AppColorsDark.summaryBlue : AppColors.summaryBlue,
              isDark ? AppColorsDark.summaryCyan : AppColors.summaryCyan,
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          )
        : null);

    final insets = padding ?? const EdgeInsets.symmetric(horizontal: 20, vertical: 18);
    final radius = borderRadius ?? AppRadius.md;

    return Container(
      width: double.infinity,
      padding: insets,
      decoration: BoxDecoration(
        gradient: effectiveGradient,
        color: effectiveGradient == null ? cs.surface : null,
        borderRadius: BorderRadius.circular(radius),
        border: effectiveGradient == null
            ? Border.all(color: cs.outlineVariant)
            : null,
      ),
      child: body,
    );
  }
}
