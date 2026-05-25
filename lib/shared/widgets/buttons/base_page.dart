import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_gradients.dart';

abstract class BasePage extends StatelessWidget {
  const BasePage({super.key});

  /// [screenTitle] لعنوان الصفحة (في حال استخدام AppBar)
  String get screenTitle => '';

  /// [isLoader] لتحديد ما إذا كانت الصفحة هي شاشة التحميل
  /// إذا كانت true، سيتم إلغاء SafeArea وتخصيص التعامل مع الحواف
  bool get isLoader => false;

  bool get useBackgroundGradient => true;

  /// [buildBody] المحتوى الأساسي الذي سيتم تنفيذه في كل صفحة
  Widget buildBody(BuildContext context);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      // نترك المساحة لـ Scaffold ليمتد خلف الأجزاء العلوية والسفلية
      extendBodyBehindAppBar: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppGradients.loadingBackgroundGradient,
          image: DecorationImage(
            image: AssetImage('assets/backgrounds/spine_bg.png'),
            fit: BoxFit.cover,
            opacity: 0.3,
          ),
        ),
        // منطق احترافي: شاشة التحميل تأخذ كامل المساحة، الصفحات الأخرى تستخدم SafeArea
        child: isLoader
            ? buildBody(context)
            : SafeArea(child: buildBody(context)),
      ),
    );
  }
}
