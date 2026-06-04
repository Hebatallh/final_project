import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/text_styles.dart';

class SummaryCardWidget extends StatelessWidget {
  final String summaryText;

  const SummaryCardWidget({
    super.key,
    required this.summaryText,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            isDark ? AppColorsDark.summaryBlue : AppColors.summaryBlue,
            isDark ? AppColorsDark.summaryCyan : AppColors.summaryCyan,
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: AppRadius.mdRadius,
      ),
      child: Column(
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
            summaryText,
            style: AppTextStyles.instance.bodyMedium.copyWith(
              color: isDark ? AppColorsDark.summaryTextBlue : AppColors.summaryTextBlue,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
