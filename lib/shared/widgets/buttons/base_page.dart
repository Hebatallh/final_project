// lib/shared/widgets/base_page.dart
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:rive/rive.dart' show RiveAnimation;
import '../../../core/theme/app_colors.dart';

abstract class BasePage extends StatelessWidget {
  const BasePage({super.key});

  String get screenTitle;

  Widget buildBody(BuildContext context);

  PreferredSizeWidget? buildAppBar(BuildContext context) => null;

  bool get hasAppBar => true;

  Color get backgroundColor => AppColors.iceBackground;

  /// 🔥 تحكم هل نبي animation ولا لا
  bool get useAnimationBackground => false;

  /// 🔥 تقدر تغيّر ملف الريف لو حبيت
  String get riveAsset => "assets/RiveAssets/shapes.riv";

  /// 🔥 تقدر تغيّر الصورة
  String get backgroundImage => "assets/Backgrounds/Spline.png";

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
    final size = MediaQuery.of(context).size;
    final appBar = hasAppBar ? buildAppBar(context) : null;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar:
          appBar ??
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
          /// 🎬 الخلفية (تشتغل بس لو فعلتها)
          if (useAnimationBackground) ...[
            Positioned(
              bottom: 200,
              left: 80,
              width: size.width * 1.8,
              child: Image.asset(backgroundImage, fit: BoxFit.cover),
            ),

            RiveAnimation.asset(riveAsset, fit: BoxFit.cover),

            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
                child: const SizedBox.expand(),
              ),
            ),
          ],

          /// 📱 محتوى الصفحة
          SafeArea(child: buildBody(context)),
        ],
      ),
    );
  }
}
