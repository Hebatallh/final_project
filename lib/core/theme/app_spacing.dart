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
  SizedBox get verticalSM => const SizedBox(height: smValue); // تطابق الـ 8 بكسل
  @override
  SizedBox get verticalMD => const SizedBox(height: mdValue);
  @override
  SizedBox get verticalLG => const SizedBox(height: lgValue);
  @override
  SizedBox get verticalXL => const SizedBox(height: xlValue); // تطابق الـ 32 بكسل
  @override
  SizedBox get verticalXXL => const SizedBox(height: xxlValue);

  // 🌟 قيم مخصصة لصفحات المصادقة (Auth Gaps) للحفاظ على أبعاد الصفحة الأصلية حرفياً
  SizedBox get verticalTopSafeAreaGap => const SizedBox(height: 10);      // تطابق المسافة العلوية 10
  SizedBox get verticalAuthFormGap => const SizedBox(height: 18);         // تطابق المسافة بين الحقول 18
  SizedBox get verticalLogoAndTabGap => const SizedBox(height: 20);       // تطابق المسافة 20 بين العناصر
  SizedBox get verticalToggleToInputGap => const SizedBox(height: 11);    // تعديل لتطابق المسافة 11 الأصلية
  SizedBox get verticalHeaderToToggleGap => const SizedBox(height: 25);   // تطابق المسافة 25
  SizedBox get verticalButtonToFooterGap => const SizedBox(height: 35);   // تطابق المسافة 35 في الأسفل
  SizedBox get verticalForgotPasswordGap => const SizedBox(height: 12);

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
  // Common Paddings (مطابقة للأصل بدقة متناهية)
  // =========================
  
  @override
  // الحشوة المخصصة لصفحة التسجيل بدقة (حشوة جانبية 24 وعمودية 20)
  EdgeInsets get screenPadding => const EdgeInsets.symmetric(horizontal: lgValue, vertical: 20.0);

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