// import 'package:flutter/material.dart';
// import 'package:finalproject/core/theme/app_spacing.dart';
// import 'package:finalproject/shared/widgets/buttons/base_page.dart';

// /// ==========================================================
// /// Auth Page
// /// Base layout for authentication screens
// /// ==========================================================
// abstract class AuthPage extends BasePage {
//   const AuthPage({super.key});

//   @override
//   String get screenTitle => 'SpineAI';

//   @override
//   bool get hasAppBar => false;

//   /// Soft medical gradient
//   @override
//   bool get useBackgroundGradient => true;

//   /// Subtle spine background
//   @override
//   String? get backgroundImagePath =>
//       'assets/Backgrounds/spine_bg.png';

//   /// Standard auth page padding
//   EdgeInsets get authPadding => EdgeInsets.symmetric(
//         horizontal: AppSpacing.instance.lg,
//         vertical: AppSpacing.instance.xxl,
//       );

//   /// Main auth page content
//   Widget buildAuthBody(BuildContext context);

//   @override
//   Widget buildBody(BuildContext context) {
//     return SafeArea(
//       child: SingleChildScrollView(
//         physics: const BouncingScrollPhysics(),
//         padding: authPadding,
//         child: buildAuthBody(context),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:finalproject/shared/widgets/pages/base_page.dart'; // تأكدي من مسار ملف BasePage الأصلي
import 'package:finalproject/core/theme/app_spacing.dart';

abstract class AuthPage extends BasePage {
  const AuthPage({super.key});

  double get topPadding => 25;

  // هذه الدالة التي ستقوم الصفحات الابنة بملئها (مثل حقول الإدخال والزر الرئيسي فقط)
  Widget buildAuthBody(BuildContext context);

  // صفحات الـ Auth تشترك دائماً في هذه الخصائص الهيكلية الافتراضية
  @override
  bool get useBackgroundGradient => true;

  @override
  bool get useSafeArea => true;

  @override
  bool get hasAppBar => false;

  @override
  Widget buildBody(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      // استخدام حشوة الشاشة الموحدة بالـ OOP بدلاً من القيم اليدوية الثابتة
      padding: AppSpacing.instance.screenPadding, 
      child: Column(
        children: [
          SizedBox(height: topPadding),
          buildAuthBody(context),
        ],
      ),
    );
  }
}