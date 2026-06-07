import 'dart:async';

import 'package:finalproject/features/auth/presentation/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/app_animations.dart';
import 'package:finalproject/core/theme/text_styles.dart';

import 'package:finalproject/features/auth/presentation/widgets/auth_logo.dart';
import 'package:finalproject/shared/widgets/buttons/app_bottom_nav.dart';

import 'package:finalproject/features/auth/presentation/controller/VerifyEmailController.dart';
import 'package:finalproject/features/auth/presentation/controller/auth_results.dart';
import 'package:android_intent_plus/android_intent.dart';
import 'package:android_intent_plus/flag.dart';

// ✅ استيراد صفحة التحليل + المخزن المؤقت
import 'package:finalproject/features/auth/presentation/pages/progress_tracking_screen.dart';
import 'package:finalproject/features/scan/presentation/pages/camera_view_screen.dart'; // حيث يوجد PendingAnalysis — عدّل المسار

class VerifyEmailPage extends StatefulWidget {
  final String? email;

  const VerifyEmailPage({
    super.key,
    this.email,
  });

  @override
  State<VerifyEmailPage> createState() => _VerifyEmailPageState();
}

class _VerifyEmailPageState extends State<VerifyEmailPage>
    with WidgetsBindingObserver {
  late final VerifyEmailController controller;

  bool _showSuccessOverlay = false;
  bool _navigationTriggered = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    controller = VerifyEmailController();

    controller.addListener(_onStateChanged);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _openEmailApp();
    });

    controller.resendVerification();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    controller.removeListener(_onStateChanged);
    controller.dispose();

    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      controller.checkVerification();
    }
  }

  void _onStateChanged() {
    if (!mounted) return;

    setState(() {});

    final state = controller.state;

    state.when(
      initial: () {},
      loading: () {},
      validating: (_) {},
      unauthenticated: () {},
      emailVerificationRequired: (_) {},
      info: (_) {},
      failure: (message, _) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
      },
      success: (_) async {
        if (_navigationTriggered) return;

        _navigationTriggered = true;

        setState(() {
          _showSuccessOverlay = true;
        });

        await Future.delayed(const Duration(seconds: 2));

        if (!mounted) return;

        // ✅ بعد تأكيد الإيميل → هل عنده صور منتظرة للتحليل؟
        if (PendingAnalysis.hasPending) {
          // Navigator.pushReplacementNamed(context, '/progress');
          // أو استخدم MaterialPageRoute مباشرة:
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const ProgressTrackingScreen()),
          );
        } else {
          // Navigator.pushReplacementNamed(context, '/intro');
                    Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HomeScreen()),
          );
        }
      },
    );
  }

  Future<void> _openEmailApp() async {
    try {
      final intent = AndroidIntent(
        action: 'android.intent.action.MAIN',
        category: 'android.intent.category.APP_EMAIL',
        flags: <int>[Flag.FLAG_ACTIVITY_NEW_TASK],
      );

      await intent.launch();
    } catch (e) {
      if (!mounted) return;

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Email App Not Found'),
          content: const Text(
            'Please open your email manually and click the verification link.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  Future<void> _resendVerification() async {
    await controller.resendVerification();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.lgValue,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AppSpacing.instance.verticalXXL,

                    const AuthLogo(),

                    AppSpacing.instance.verticalLG,

                    AppAnimations.slideInY(
                      begin: 0.3,
                      delay: 150.ms,
                      child: Column(
                        children: [
                          Text(
                            'Check Your Email',
                            style: AppTextStyles.instance.displayMedium.copyWith(
                              color: AppColors.darkText,
                            ),
                          ),

                          AppSpacing.instance.verticalSM,

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              "We've sent a verification link to:\n${widget.email ?? 'your email'}",
                              textAlign: TextAlign.center,
                              style: AppTextStyles.instance.bodyMedium.copyWith(
                                color: AppColors.mediumText,
                              ),
                            ),
                          ),

                          AppSpacing.instance.verticalSM,

                          // ✅ رسالة تحفيزية إذا كان عنده تحليل منتظر
                          if (PendingAnalysis.hasPending)
                            Container(
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.blue[50],
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.blue[200]!),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.info_outline,
                                      color: Colors.blue[600], size: 20),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      'Verify your email to unlock your posture analysis results!',
                                      style: TextStyle(
                                        color: Colors.blue[700],
                                        fontSize: 13,
                                        height: 1.4,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),

                    AppSpacing.instance.verticalXL,

                    const Icon(
                      Icons.mark_email_read_rounded,
                      size: 90,
                      color: AppColors.primary,
                    ).animate().fadeIn().scale(),

                    AppSpacing.instance.verticalXL,

                    PrimaryButton(
                      text: 'Open Email App',
                      icon: Icons.mark_email_unread_rounded,
                      onPressed: _openEmailApp,
                    ),

                    AppSpacing.instance.verticalLG,

                    _buildResendSection(),
                  ],
                ),
              ),
            ),
          ),

          if (_showSuccessOverlay) _buildSuccessOverlay(),
        ],
      ),
    );
  }

  Widget _buildResendSection() {
    return AppAnimations.fadeIn(
      delay: 500.ms,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Didn't receive the link? ",
            style: AppTextStyles.instance.bodyMedium,
          ),
          GestureDetector(
            onTap: controller.isResending ? null : _resendVerification,
            child: Text(
              controller.isResending ? 'Sending...' : 'Resend',
              style: AppTextStyles.instance.bodyMedium.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessOverlay() {
    return Positioned.fill(
      child: Container(
        color: Colors.black.withOpacity(0.55),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle_rounded,
                  color: Colors.green,
                  size: 110,
                ),
              ).animate().scale(duration: 500.ms).fadeIn(),

              const SizedBox(height: 20),

              const Text(
                'Email Verified',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(),

              // ✅ رسالة إضافية لو عنده تحليل منتظر
              if (PendingAnalysis.hasPending) ...[
                const SizedBox(height: 10),
                const Text(
                  'Loading your analysis results...',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                  ),
                ).animate().fadeIn(delay: 300.ms),
              ],
            ],
          ),
        ),
      ),
    );
  }
}