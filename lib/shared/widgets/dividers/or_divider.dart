import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({
    super.key,
    this.text = 'OR',
    this.lineColor,
    this.textColor,
    this.lineThickness = 1.0,
    this.horizontalPadding,
    this.verticalMargin,
  });

  final String text;
  final Color? lineColor;
  final Color? textColor;
  final double lineThickness;
  final EdgeInsetsGeometry? horizontalPadding;
  final EdgeInsetsGeometry? verticalMargin;

  Color get _lineColor =>
      lineColor ?? AppColors.darkText.withValues(alpha: 0.3);

  Color get _textColor => textColor ?? Colors.white.withValues(alpha: 0.6);

  EdgeInsetsGeometry get _horizontalPadding =>
      horizontalPadding ??
      EdgeInsets.symmetric(horizontal: AppSpacing.instance.md);

  EdgeInsetsGeometry get _verticalMargin =>
      verticalMargin ??
      EdgeInsets.symmetric(vertical: AppSpacing.instance.lg); // 24dp مريحة

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: _verticalMargin,
      child: Row(
        children: [
          Expanded(
            child: Divider(color: _lineColor, thickness: lineThickness),
          ),
          Padding(
            padding: _horizontalPadding,
            child: Text(
              text,
              style: AppTextStyles.instance.bodySmall.copyWith(
                color: _textColor,
                letterSpacing: 1.2,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Divider(color: _lineColor, thickness: lineThickness),
          ),
        ],
      ),
    );
  }
}
