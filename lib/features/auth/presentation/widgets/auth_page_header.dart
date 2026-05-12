import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_logo.dart';
import 'package:flutter/material.dart';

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
        SizedBox(height: AppSpacing.xs),
        Text(title, style: AppTextStyles.title),
        SizedBox(height: AppSpacing.sm),
        Text(subtitle, style: AppTextStyles.subtitle),
      ],
    );
  }
}
