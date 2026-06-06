import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
<<<<<<< HEAD:lib/features/auth/presentation/pages/email/email_verification_page.dart
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:finalproject/shared/widgets/buttons/app_button.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_footer.dart';
=======
import 'package:firebase_auth/firebase_auth.dart';
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d:lib/features/auth/presentation/pages/email/EmailVerificationPage.dart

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

<<<<<<< HEAD:lib/features/auth/presentation/pages/email/email_verification_page.dart
=======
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

>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d:lib/features/auth/presentation/pages/email/EmailVerificationPage.dart
  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    controller.removeListener(_onStateChanged);
    controller.dispose();

    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(
    AppLifecycleState state,
  ) {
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

        await Future.delayed(
          const Duration(seconds: 2),
        );

        if (!mounted) return;

        Navigator.pushReplacementNamed(
          context,
          '/intro',
        );
      },
    );
  }
Future<void> _openEmailApp() async {
  try {
    final intent = AndroidIntent(
      action: 'android.intent.action.MAIN',
      category: 'android.intent.category.APP_EMAIL',
      flags: <int>[
        Flag.FLAG_ACTIVITY_NEW_TASK,
      ],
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
    final cs = Theme.of(context).colorScheme;
    final bgColor = cs.surface;

    return Scaffold(
<<<<<<< HEAD:lib/features/auth/presentation/pages/email/email_verification_page.dart
      backgroundColor: bgColor,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              bgColor,
              bgColor.withValues(alpha: 0.7),
              cs.surface,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                
                // 1. الأيقونة المتحركة (مغلف بريد مشع متناسق مع الشعار الأساسي)
                _buildAnimatedLogo(),
                const SizedBox(height: 35),
                
                // 2. نصوص العنوان ورسالة توجيه المستخدم مع بريده الإلكتروني
                _buildHeaderTexts(),
                const SizedBox(height: 40),
                
                // 3. الحقول الأربعة لـ OTP (تأثير دخول الشلال المتتابع صعوداً)
                _buildOtpFields(),
                const SizedBox(height: 40),
                
                // 4. زر التأكيد الرئيسي باللمسة الزجاجية ثلاثية الأبعاد والوهج السفلي
                _buildSubmitButton(),
                const SizedBox(height: 35),
                
                // 5. خيار إعادة إرسال الرمز للمستخدم
                AuthFooter(
                  text: "Didn't receive the code? ",
                  actionText: "Resend",
                  onTap: () {},
                ).animate(delay: 800.ms).fadeIn(duration: 500.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // MARK: - بناء الأجزاء البرمجية للواجهة (UI Components)

  Widget _buildAnimatedLogo() {
    final cs = Theme.of(context).colorScheme;
    final gradient = LinearGradient(
      colors: [cs.primary, cs.secondary],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );
    return Stack(
      alignment: Alignment.center,
      children: [
        // تأثير التوهج النبضي المستمر خلف الأيقونة
        Container(
          width: 130,
          height: 130,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: cs.primary.withValues(alpha: 0.08),
          ),
        )
            .animate(onPlay: (controller) => controller.repeat(reverse: true))
            .scale(
              begin: const Offset(0.95, 0.95),
              end: const Offset(1.12, 1.12),
              duration: const Duration(milliseconds: 3500),
              curve: Curves.easeInOut,
            ),
 // مربع الأيقونة المنحني بزاوية فخمة ودخول مركّب (صعود مع دوران خفيف)
        Container(
          width: 85,
          height: 85,
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: cs.primary.withValues(alpha: 0.25),
                blurRadius: 24,
                offset: const Offset(0, 8),
              )
            ],
          ),
          child: Center(
            child: Icon(
              Symbols.mark_email_unread, // أيقونة بريد غير مقروء/تحقق
              size: 40,
              color: cs.onPrimary,
            ),
          ),
        )
            .animate()
            .slideY(begin: 0.6, end: 0, duration: 850.ms, curve: Curves.easeOutBack)
            .rotate(begin: -0.4, end: 0, duration: 850.ms, curve: Curves.easeOutCubic)
            .fadeIn(duration: 600.ms),
      ],
    );
  }

  Widget _buildHeaderTexts() {
    final cs = Theme.of(context).colorScheme;
    return Column(
      children: [
        Text(
          "Verify Your Email",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: cs.onSurface,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: TextStyle(
                fontSize: 14,
                color: cs.onSurfaceVariant,
                fontWeight: FontWeight.w500,
                height: 1.5,
              ),
              children: [
                const TextSpan(text: "We have sent a 4-digit verification code to\n"),
                TextSpan(
                  text: widget.email,
                  style: TextStyle(
                    color: cs.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
=======
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.lgValue,
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d:lib/features/auth/presentation/pages/email/EmailVerificationPage.dart
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AppSpacing.instance.verticalXXL,

<<<<<<< HEAD:lib/features/auth/presentation/pages/email/email_verification_page.dart
  Widget _buildOtpFields() {
    final cs = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(4, (index) {
        return Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: cs.surfaceContainerLow.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: cs.outlineVariant,
              width: 1.5,
            ),
          ),
          child: Center(
            child: TextFormField(
              controller: _controllers[index],
              focusNode: _focusNodes[index],
              onChanged: (value) => _onOtpChanged(value, index),
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              maxLength: 1,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: cs.onSurface,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                counterText: "",
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        )
            .animate(delay: (300 + (index * 100)).ms)
            .slideY(begin: 0.3, end: 0, duration: 600.ms, curve: Curves.easeOut)
            .fadeIn(duration: 500.ms);
      }),
    );
  }

  Widget _buildSubmitButton() {
    return AppButton(
      text: 'Verify Code',
      icon: Icons.check_circle_outline_rounded,
      height: 56,
      borderRadius: 16,
      onTap: () {
        // TODO: verify OTP code
      },
    )
        .animate(delay: 700.ms)
        .slideY(begin: 0.4, end: 0, duration: 700.ms, curve: Curves.easeOutBack)
        .fadeIn(duration: 500.ms);
  }

=======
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
                        ],
                      ),
                    ),

                    AppSpacing.instance.verticalXL,

                    const Icon(
                      Icons.mark_email_read_rounded,
                      size: 90,
                      color: AppColors.primary,
                    )
                        .animate()
                        .fadeIn()
                        .scale(),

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

          if (_showSuccessOverlay)
            _buildSuccessOverlay(),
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
            onTap: controller.isResending
                ? null
                : _resendVerification,
            child: Text(
              controller.isResending
                  ? 'Sending...'
                  : 'Resend',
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
              )
                  .animate()
                  .scale(
                    duration: 500.ms,
                  )
                  .fadeIn(),

              const SizedBox(height: 20),

              const Text(
                'Email Verified',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(),
            ],
          ),
        ),
      ),
    );
  }
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d:lib/features/auth/presentation/pages/email/EmailVerificationPage.dart
}