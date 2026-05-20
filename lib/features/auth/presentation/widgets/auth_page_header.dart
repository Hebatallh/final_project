import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_logo.dart';

class AuthPageHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final double logoSize;

  const AuthPageHeader({
    super.key,
    this.title = 'SpineAI',
    required this.subtitle,
    this.logoSize = 130,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 2. الصورة (اللوجو)
        Image.asset(
          'assets/sticker.png',
          width: logoSize, // تم إضافة الحجم لكي لا تأخذ الصورة حجماً عشوائياً
          height: logoSize,
        ),

        // ملاحظة: قمت بإيقاف AuthLogo مؤقتاً لأنك تستخدم الصورة الآن بدلاً منه.
        // إذا كنت تحتاجه يمكنك مسح علامتي //
        // AuthLogo(height: logoSize, width: logoSize),
        AppSpacing.instance.verticalXS,

        // 3. النص الرئيسي
        Text(
          title,
          style: AppTextStyles.instance.displayLarge.copyWith(fontSize: 34),
        ),

        AppSpacing.instance.verticalSM,

        // 4. النص الفرعي
        Text(
          subtitle,
          style: AppTextStyles.instance.headlineSmall.copyWith(
            color: AppColors.mediumGray,
          ),
        ),
      ],
    );
  }
}
