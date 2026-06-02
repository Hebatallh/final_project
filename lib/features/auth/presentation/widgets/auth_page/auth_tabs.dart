import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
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
    return Container(
      height: 52,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        // إصلاح خطأ التسمية وتحديث الشفافية وفق التحديثات الأخيرة لكودكِ
        color: AppColors.border.withValues(alpha: 0.6),
        borderRadius: AppRadius.mdRadius, // مقاس انحناء الحاوية الخارجية 16 المعتمد
      ),
      child: Row(
        children: [
          _tab("Sign In", 0),
          _tab("Sign Up", 1),
        ],
      ),
    );
  }

  Widget _tab(String text, int index) {
    final isSelected = selectedIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged?.call(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.surface : Colors.transparent, // الأبيض النقي عند الاختيار
            borderRadius: BorderRadius.circular(12),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    )
                  ]
                : null,
          ),
          child: Text(
            text,
            // تطبيق الـ OOP وربط النص بخطوط الهوية الموحدة لحفظ التناسق العريض
            style: AppTextStyles.instance.labelLarge.copyWith(
              color: isSelected
                  ? AppColors.textPrimary // الأسود الداكن المعتمد للهوية
                  : AppColors.textSecondary, // الرمادي الفرعي للحالات غير النشطة
            ),
          ),
        ),
      ),
    );
  }
}