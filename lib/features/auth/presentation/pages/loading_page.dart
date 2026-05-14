import 'dart:async';
import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/features/auth/presentation/pages/login_page.dart';
import 'package:finalproject/shared/widgets/buttons/base_page.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_page_header.dart'; // ← استيراد AuthPageHeader

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});
  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer(const Duration(seconds: 2), _openLogin);
  }

  void _openLogin() {
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const _LoadingView();
  }
}

class _LoadingView extends BasePage {
  const _LoadingView();

  @override
  String get screenTitle => 'SpineAI';

  @override
  bool get hasAppBar => false;

  @override
  bool get useAnimationBackground => true; // ← الخلفية المتحركة

  @override
  Widget buildBody(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // استخدام AuthPageHeader بدلاً من _buildBrandingSection
          const AuthPageHeader(
            subtitle: 'Smart Spine Health',
            logoSize: 100, // الحجم المناسب لصفحة التحميل
          ),
          AppSpacing.instance.verticalXXL,
          _buildLoadingIndicator(),
        ],
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Loading data...',
          style: AppTextStyles.instance.bodySmall.copyWith(
            color: Colors.white70,
          ),
        ),
        AppSpacing.instance.verticalSM,
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Container(
            height: 6,
            color: Colors.white.withValues(alpha: 0.1),
            child: const LinearProgressIndicator(
              backgroundColor: Colors.transparent,
              color: AppColors.spineGlow,
            ),
          ),
        ),
      ],
    );
  }
}