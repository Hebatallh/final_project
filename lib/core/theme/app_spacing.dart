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


  @override
  double get xs => 4;

  @override
  double get sm => 8;

  @override
  double get md => 16;

  @override
  double get lg => 24;

  @override
  double get xl => 32;

  @override
  double get xxl => 48;


  @override
  SizedBox get verticalXS => SizedBox(height: xs);

  @override
  SizedBox get verticalSM => SizedBox(height: sm);

  @override
  SizedBox get verticalMD => SizedBox(height: md);

  @override
  SizedBox get verticalLG => SizedBox(height: lg);

  @override
  SizedBox get verticalXL => SizedBox(height: xl);

  @override
  SizedBox get verticalXXL => SizedBox(height: xxl);


  @override
  SizedBox get horizontalXS => SizedBox(width: xs);

  @override
  SizedBox get horizontalSM => SizedBox(width: sm);

  @override
  SizedBox get horizontalMD => SizedBox(width: md);

  @override
  SizedBox get horizontalLG => SizedBox(width: lg);

  @override
  SizedBox get horizontalXL => SizedBox(width: xl);

  @override
  SizedBox get horizontalXXL => SizedBox(width: xxl);


  @override
  EdgeInsets get screenPadding => EdgeInsets.all(md);

  @override
  EdgeInsets get cardPadding => EdgeInsets.all(lg);

  @override
  EdgeInsets get inputPadding => EdgeInsets.symmetric(
        horizontal: md,
        vertical: sm,
      );

  @override
  EdgeInsets get sectionPadding => EdgeInsets.symmetric(
        vertical: lg,
      );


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

  SizedBox get verticalXXS => const SizedBox(height: 4);
SizedBox get verticalXXXL => const SizedBox(height: 80);
}