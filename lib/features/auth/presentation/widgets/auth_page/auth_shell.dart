import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import '../auth_logo.dart';
import '../../pages/login_page/auth_header_login.dart';
import 'auth_tabs.dart';

class AuthShell extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;
  final int selectedIndex;
  final Function(int)? onTabChanged;

  const AuthShell({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
    this.selectedIndex = 0,
    this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // 1. الشعار المتوهج والمتحرك
        const AuthLogo(),
        const SizedBox(height: 35), // معايرة المسافات البينية لتطابق الواجهة الأساسية

        // 2. العناوين الترحيبية الديناميكية
        AuthHeader(
          title: title,
          subtitle: subtitle,
        ),
        AppSpacing.instance.verticalLG,

        // 3. أزرار تبديل الشاشات التفاعلية
        AuthTabs(
          selectedIndex: selectedIndex,
          onChanged: onTabChanged,
        ),
        const SizedBox(height: 28), // المسافة المخصصة للانتقال لحقول الإدخال

        // 4. الحقول الممررة من الصفحات الفرعية
        child,
      ],
    );
  }
}