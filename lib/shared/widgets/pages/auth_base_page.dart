import 'package:flutter/material.dart';
import 'base_page.dart'; // تأكدي من مطابقة مسار ملف BasePage الأصلي في مشروعك

abstract class AuthBasePage extends BasePage {
  const AuthBasePage({super.key});

  // جميع صفحات الـ Auth تشترك في هذه الخصائص كقيمة افتراضية
  // استخدام السهم التعبيري (=>) هنا ممتاز، مع إمكانية عمل Override لها في أي صفحة فرعية عند الضرورة القصوى

  @override
  bool get useBackgroundGradient => true;

  @override
  bool get useSafeArea => true;

  @override
  bool get hasAppBar => false;
}