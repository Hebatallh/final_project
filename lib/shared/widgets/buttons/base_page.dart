import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../backgrounds/animated_background.dart';

abstract class BasePage extends StatelessWidget {
  const BasePage({super.key});

  String get screenTitle;
  Widget buildBody(BuildContext context);
  PreferredSizeWidget? buildAppBar(BuildContext context) => null;
  bool get hasAppBar => true;
  Color get backgroundColor => AppColors.iceBackground;

  /// تفعيل الخلفية المتحركة
  bool get useAnimationBackground => false;

  // معاملات الخلفية (قابلة للتجاوز)
  String get riveAsset => "assets/RiveAssets/shapes.riv";
  String get backgroundImage => "assets/Backgrounds/Spline.png";
  double get blurSigmaX => 40;
  double get blurSigmaY => 40;
  double? get backgroundBottomOffset => null;
  double? get backgroundLeftOffset => null;
  double get backgroundWidthFactor => 1.8;
  bool get showRive => true;
  bool get showBackgroundImage => true;
  bool get showBlur => true;

  void showSnackBar(BuildContext context, String message, {Color? color}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color ?? AppColors.primaryBlue,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appBar = hasAppBar ? buildAppBar(context) : null;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: appBar ??
          (hasAppBar
              ? AppBar(
                  title: Text(
                    screenTitle,
                    style: const TextStyle(color: AppColors.darkText),
                  ),
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  centerTitle: true,
                  iconTheme: const IconThemeData(color: AppColors.primaryBlue),
                )
              : null),
      body: Stack(
        children: [
          if (useAnimationBackground)
            AnimatedBackground(
              riveAsset: riveAsset,
              backgroundImage: backgroundImage,
              blurSigmaX: blurSigmaX,
              blurSigmaY: blurSigmaY,
              backgroundBottomOffset: backgroundBottomOffset,
              backgroundLeftOffset: backgroundLeftOffset,
              backgroundWidthFactor: backgroundWidthFactor,
              showRive: showRive,
              showBackgroundImage: showBackgroundImage,
              showBlur: showBlur,
            ),
          SafeArea(child: buildBody(context)),
        ],
      ),
    );
  }
}