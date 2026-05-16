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
        AuthLogo(height: logoSize, width: logoSize),
        AppSpacing.instance.verticalXS,
        Text(
          title,
          style: AppTextStyles.instance.displayLarge.copyWith(
            fontSize: 34,
          ),
        ),
        AppSpacing.instance.verticalSM,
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
//زر الرجوع