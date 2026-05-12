import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: 20,
      ),
      child: Row(
        children: [
          Expanded(
            child: Divider(
              color: AppColors.darkText.withValues(
                alpha: 0.3,
              ), // تقليل الشفافية لدمجه مع الخلفية
              thickness: 1, // سمك الخط
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'OR', // تغييرها لـ uppercase يعطي طابعاً احترافياً
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.6),
                fontSize: 12,
                fontWeight: FontWeight.w600, // جعل الخط أسمك قليلاً
                letterSpacing: 1.2, // تباعد الأحرف يعطي لمسة عصرية
              ),
            ),
          ),

          Expanded(
            child: Divider(
              color: AppColors.darkText.withValues(alpha: 0.3),
              thickness: 1,
            ),
          ),
        ],
      ),
    );
  }
}
