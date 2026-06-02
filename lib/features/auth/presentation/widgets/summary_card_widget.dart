import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/text_styles.dart';

/// ==========================================================
/// Summary Card Widget
/// بطاقة ملخص الخطة المخصصة في الخطوة الأخيرة
/// ==========================================================
class SummaryCardWidget extends StatelessWidget {
  final String summaryText;

  const SummaryCardWidget({
    super.key,
    required this.summaryText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE8F4FF), Color(0xFFD6F5F0)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: AppRadius.instance.medium,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your personalized plan:',
            style: AppTextStyles.instance.bodySmall.copyWith(
              color: const Color(0xFF5580B0),
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            summaryText,
            style: AppTextStyles.instance.bodySmall.copyWith(
              color: const Color(0xFF1A4070),
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
