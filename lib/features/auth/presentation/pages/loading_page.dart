import 'dart:async';
import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/features/auth/presentation/pages/login_page.dart';
import 'package:finalproject/shared/widgets/buttons/base_page.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_page_header.dart';

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> with TickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final AnimationController _progressController;
  
  late final Animation<double> _progressAnimation;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();

    // متحكم التحميل
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );

    // متحكم النبض (Pulse/Glow)
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _progressAnimation = CurvedAnimation(
      parent: _progressController,
      curve: Curves.easeOutCubic, // منحنى يعطي إحساساً أكثر واقعية للتحميل
    );

    _fadeAnimation = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _glowAnimation = Tween<double>(begin: 12.0, end: 28.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // تشغيل الحركات
    _pulseController.repeat(reverse: true);
    _progressController.forward().then((_) => _openLogin());
  }

  void _openLogin() {
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (_, animation, __) => FadeTransition(
          opacity: animation,
          child: const LoginPage(),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _LoadingView(
      progressAnimation: _progressAnimation,
      fadeAnimation: _fadeAnimation,
      glowAnimation: _glowAnimation,
    );
  }
}

class _LoadingView extends BasePage {
  final Animation<double> progressAnimation;
  final Animation<double> fadeAnimation;
  final Animation<double> glowAnimation;

  const _LoadingView({
    required this.progressAnimation,
    required this.fadeAnimation,
    required this.glowAnimation,
  });

  @override
  String get screenTitle => 'SpineAI';

  @override
  bool get hasAppBar => false;

  @override
  bool get useAnimationBackground => true;

  @override
  Widget buildBody(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedBuilder(
              animation: Listenable.merge([fadeAnimation, glowAnimation]),
              builder: (context, _) {
                return Opacity(
                  opacity: fadeAnimation.value,
                  child: Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.spineGlow.withValues(alpha: 0.35),
                          blurRadius: glowAnimation.value,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: const AuthPageHeader(
                      subtitle: 'Smart Spine Health',
                      logoSize: 105,
                    ),
                  ),
                );
              },
            ),

            AppSpacing.instance.verticalXXL,

            Text(
              'Preparing your experience...',
              style: AppTextStyles.instance.bodyMedium.copyWith(
                color: const Color.fromARGB(255, 8, 0, 0),
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3,
              ),
            ),

            AppSpacing.instance.verticalMD,

            Text(
              'Analyzing posture system & loading AI modules',
              textAlign: TextAlign.center,
              style: AppTextStyles.instance.bodySmall.copyWith(
                color: const Color.fromARGB(179, 5, 0, 0),
                height: 1.5,
              ),
            ),

            AppSpacing.instance.verticalXL,

            _AnimatedCenterProgress(progressAnimation: progressAnimation),

            AppSpacing.instance.verticalMD,

            AnimatedBuilder(
              animation: progressAnimation,
              builder: (context, _) {
                final percent = (progressAnimation.value * 100).toInt();
                return Semantics( // إضافة Semantics لسهولة الوصول (Accessibility)
                  label: 'Loading progress $percent percent',
                  child: Text(
                    '$percent%',
                    style: AppTextStyles.instance.bodySmall.copyWith(
                      color: AppColors.spineGlow,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedCenterProgress extends StatelessWidget {
  final Animation<double> progressAnimation;

  const _AnimatedCenterProgress({required this.progressAnimation});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 240,
      height: 8, // تم تحديد الارتفاع هنا لتوحيده
      child: ClipRRect(
        borderRadius: BorderRadius.circular(100),
        child: Stack(
          alignment: Alignment.centerLeft, // مهم جداً لضمان بدء التحميل من اليسار
          children: [
            // الخلفية الرمادية (خارج الـ AnimatedBuilder لأنها ثابتة)
            Container(
              color: Colors.white.withValues(alpha: 0.08),
            ),
            
            // شريط التحميل الملون (هو فقط ما يتم إعادة بنائه)
            AnimatedBuilder(
              animation: progressAnimation,
              builder: (context, _) {
                return FractionallySizedBox(
                  widthFactor: progressAnimation.value, // التمدد بناءً على الأنيميشن
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.primaryBlue,
                          AppColors.spineGlow,
                        ],
                      ), // تم إصلاح خطأ القوس الزائد هنا
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}