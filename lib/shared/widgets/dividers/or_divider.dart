// import 'package:flutter/material.dart';
// import 'package:finalproject/core/theme/app_colors.dart';
// import 'package:finalproject/core/theme/app_spacing.dart';
// import 'package:finalproject/core/theme/text_styles.dart';

// /// ==========================================================
// /// Or Divider
// /// فاصل نصي "or" مناسب لصفحات المصادقة.
// /// يظهر بين زر تسجيل الدخول وأزرار التواصل الاجتماعي.
// /// ==========================================================
// class OrDivider extends StatelessWidget {
//   const OrDivider({
//     super.key,
//     this.text = 'or',
//     this.lineColor,
//     this.textColor,
//     this.lineThickness = 1.0,
//     this.horizontalPadding,
//     this.verticalMargin,
//   });

//   final String text;
//   final Color? lineColor;
//   final Color? textColor;
//   final double lineThickness;
//   final EdgeInsetsGeometry? horizontalPadding;
//   final EdgeInsetsGeometry? verticalMargin;

//   // الألوان الافتراضية للخلفية الفاتحة (صفحة تسجيل الدخول)
//   Color get _lineColor =>
//       lineColor ?? AppColors.divider.withValues(alpha: 0.6);

//   Color get _textColor =>
//       textColor ?? AppColors.mediumGray.withValues(alpha: 0.7);

//   EdgeInsetsGeometry get _horizontalPadding =>
//       horizontalPadding ??
//       EdgeInsets.symmetric(horizontal: AppSpacing.instance.md);

//   EdgeInsetsGeometry get _verticalMargin =>
//       verticalMargin ??
//       EdgeInsets.symmetric(vertical: AppSpacing.instance.lg);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: _verticalMargin,
//       child: Row(
//         children: [
//           Expanded(
//             child: Divider(
//               color: _lineColor,
//               thickness: lineThickness,
//             ),
//           ),
//           Padding(
//             padding: _horizontalPadding,
//             child: Text(
//               text.toUpperCase(), // يجعل النص "OR" ليتطابق مع التصميم
//               style: AppTextStyles.instance.bodySmall.copyWith(
//                 color: _textColor,
//                 letterSpacing: 1.2,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//           Expanded(
//             child: Divider(
//               color: _lineColor,
//               thickness: lineThickness,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart';

class OrDivider extends StatelessWidget {
  final String text;

  const OrDivider({
    super.key,
    this.text = 'or continue with',
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Divider(
            color: AppColors.lightText,
            thickness: 1,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.instance.md,
          ),
          child: Text(
            text,
            style: AppTextStyles.instance.divider,
          ),
        ),
        const Expanded(
          child: Divider(
            color: AppColors.lightText,
            thickness: 1,
          ),
        ),
      ],
    );
  }
}