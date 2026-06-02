// import 'package:flutter/widgets.dart';

// abstract class SpacingTokens {
//   double get xs;
//   double get sm;
//   double get md;
//   double get lg;
//   double get xl;
//   double get xxl;


//   SizedBox get verticalXS;
//   SizedBox get verticalSM;
//   SizedBox get verticalMD;
//   SizedBox get verticalLG;
//   SizedBox get verticalXL;
//   SizedBox get verticalXXL;


//   SizedBox get horizontalXS;
//   SizedBox get horizontalSM;
//   SizedBox get horizontalMD;
//   SizedBox get horizontalLG;
//   SizedBox get horizontalXL;
//   SizedBox get horizontalXXL;


//   EdgeInsets get screenPadding;
//   EdgeInsets get cardPadding;
//   EdgeInsets get inputPadding;
//   EdgeInsets get sectionPadding;

//   EdgeInsets only({
//     double top,
//     double bottom,
//     double left,
//     double right,
//   });
// }


// class AppSpacing implements SpacingTokens {

//   AppSpacing._();

//   static final AppSpacing instance = AppSpacing._();


//   @override
//   double get xs => 4;

//   @override
//   double get sm => 8;

//   @override
//   double get md => 16;

//   @override
//   double get lg => 24;

//   @override
//   double get xl => 32;

//   @override
//   double get xxl => 48;


//   @override
//   SizedBox get verticalXS => SizedBox(height: xs);

//   @override
//   SizedBox get verticalSM => SizedBox(height: sm);

//   @override
//   SizedBox get verticalMD => SizedBox(height: md);

//   @override
//   SizedBox get verticalLG => SizedBox(height: lg);

//   @override
//   SizedBox get verticalXL => SizedBox(height: xl);

//   @override
//   SizedBox get verticalXXL => SizedBox(height: xxl);


//   @override
//   SizedBox get horizontalXS => SizedBox(width: xs);

//   @override
//   SizedBox get horizontalSM => SizedBox(width: sm);

//   @override
//   SizedBox get horizontalMD => SizedBox(width: md);

//   @override
//   SizedBox get horizontalLG => SizedBox(width: lg);

//   @override
//   SizedBox get horizontalXL => SizedBox(width: xl);

//   @override
//   SizedBox get horizontalXXL => SizedBox(width: xxl);


//   @override
//   EdgeInsets get screenPadding => EdgeInsets.all(md);

//   @override
//   EdgeInsets get cardPadding => EdgeInsets.all(lg);

//   @override
//   EdgeInsets get inputPadding => EdgeInsets.symmetric(
//         horizontal: md,
//         vertical: sm,
//       );

//   @override
//   EdgeInsets get sectionPadding => EdgeInsets.symmetric(
//         vertical: lg,
//       );


//   @override
//   EdgeInsets only({
//     double top = 0,
//     double bottom = 0,
//     double left = 0,
//     double right = 0,
//   }) {
//     return EdgeInsets.only(
//       top: top,
//       bottom: bottom,
//       left: left,
//       right: right,
//     );
//   }

//   SizedBox get verticalXXS => const SizedBox(height: 4);
// SizedBox get verticalXXXL => const SizedBox(height: 80);
// }



import 'package:flutter/widgets.dart';

abstract class SpacingTokens {
  double get xs;
  double get sm;
  double get md;
  double get lg;
  double get xl;
  double get xxl;

  SizedBox get verticalXS;
  SizedBox get verticalSM;
  SizedBox get verticalMD;
  SizedBox get verticalLG;
  SizedBox get verticalXL;
  SizedBox get verticalXXL;

  SizedBox get horizontalXS;
  SizedBox get horizontalSM;
  SizedBox get horizontalMD;
  SizedBox get horizontalLG;
  SizedBox get horizontalXL;
  SizedBox get horizontalXXL;

  EdgeInsets get screenPadding;
  EdgeInsets get cardPadding;
  EdgeInsets get inputPadding;
  EdgeInsets get sectionPadding;

  EdgeInsets only({
    double top,
    double bottom,
    double left,
    double right,
  });
}

class AppSpacing implements SpacingTokens {
  AppSpacing._();

  static final AppSpacing instance = AppSpacing._();

  // =========================
  // Values
  // =========================
  static const double zero = 0;

  static const double xsValue = 4;
  static const double smValue = 8;
  static const double mdValue = 16;
  static const double lgValue = 24;
  static const double xlValue = 32;
  static const double xxlValue = 48;

  @override
  double get xs => xsValue;
  @override
  double get sm => smValue;
  @override
  double get md => mdValue;
  @override
  double get lg => lgValue;
  @override
  double get xl => xlValue;
  @override
  double get xxl => xxlValue;

  // =========================
  // Vertical Spaces
  // =========================
  @override
  SizedBox get verticalXS => const SizedBox(height: xsValue);
  @override
  SizedBox get verticalSM => const SizedBox(height: smValue);
  @override
  SizedBox get verticalMD => const SizedBox(height: mdValue);
  @override
  SizedBox get verticalLG => const SizedBox(height: lgValue);
  @override
  SizedBox get verticalXL => const SizedBox(height: xlValue);
  @override
  SizedBox get verticalXXL => const SizedBox(height: xxlValue);

  // قيم مخصصة للحفاظ على أبعاد الصفحة الأصلية حرفياً
  SizedBox get verticalForgotPasswordGap => const SizedBox(height: 12);
  SizedBox get verticalToggleToInputGap => const SizedBox(height: 28);

  // =========================
  // Horizontal Spaces
  // =========================
  @override
  SizedBox get horizontalXS => const SizedBox(width: xsValue);
  @override
  SizedBox get horizontalSM => const SizedBox(width: smValue);
  @override
  SizedBox get horizontalMD => const SizedBox(width: mdValue);
  @override
  SizedBox get horizontalLG => const SizedBox(width: lgValue);
  @override
  SizedBox get horizontalXL => const SizedBox(width: xlValue);
  @override
  SizedBox get horizontalXXL => const SizedBox(width: xxlValue);

  // =========================
  // Common Paddings (تم تعديلها لتطابق الأصل بدقة)
  // =========================
  
  @override
  // الصفحة الأصلية تعتمد على حشوة جانبية مقدارها 24 بكسل لراحة العين
  EdgeInsets get screenPadding => const EdgeInsets.symmetric(horizontal: lgValue, vertical: lgValue);

  @override
  EdgeInsets get cardPadding => const EdgeInsets.all(lgValue);

  @override
  EdgeInsets get inputPadding => const EdgeInsets.symmetric(
        horizontal: mdValue,
        vertical: smValue,
      );

  @override
  EdgeInsets get sectionPadding => const EdgeInsets.symmetric(
        vertical: lgValue,
      );

  EdgeInsets get horizontalScreenPadding => const EdgeInsets.symmetric(
        horizontal: lgValue,
      );

  EdgeInsets get verticalScreenPadding => const EdgeInsets.symmetric(
        vertical: lgValue,
      );

  // =========================
  // Custom
  // =========================
  @override
  EdgeInsets only({
    double top = 0,
    double bottom = 0,
    double left = 0,
    double right = 0,
  }) {
    return EdgeInsets.only(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
    );
  }
}