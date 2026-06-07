import 'dart:async';
import 'package:finalproject/features/auth/presentation/pages/login_page/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/app_theme.dart' as theme;
import 'package:finalproject/shared/widgets/pages/base_page.dart';

class SplashScreen extends BasePageStateful {
  const SplashScreen({super.key});

  @override
  bool get useBackgroundGradient => false;
  @override
  bool get useSafeArea => false;
  @override
  bool get usePageAnimation => false;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends BasePageState<SplashScreen>
    with TickerProviderStateMixin {
  // ── Controllers ───────────────────────────────────────────
  late AnimationController _pulseController;
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late AnimationController _rippleController;
  late AnimationController _dotsController;
  late AnimationController _glowController;
  late Timer _dotsTimer;

  // ── Animations ────────────────────────────────────────────
  late Animation<double> _pulseAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rippleAnimation;
  late Animation<double> _logoFadeAnimation;
  late Animation<double> _textFadeAnimation;
  late Animation<Offset> _textSlideAnimation;
  late Animation<double> _dotsAnimation;
  late Animation<double> _glowAnimation;

  int _activeDot = 0;

  @override
  void initState() {
    super.initState();

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    // Pulse — continuous
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // Fade — logo + text
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _logoFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );
    _textFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: const Interval(0.5, 1.0, curve: Curves.easeOut),
      ),
    );
    _textSlideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.4), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _fadeController,
            curve: const Interval(0.5, 1.0, curve: Curves.easeOut),
          ),
        );

    // Scale — elastic bounce
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );

    // Ripple rings
    _rippleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..repeat();
    _rippleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _rippleController, curve: Curves.easeOut),
    );

    // Dots fade in
    _dotsController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _dotsAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _dotsController, curve: Curves.easeOut));

    // Glow pulse (خلف الأيقونة)
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
    _glowAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    // ── تسلسل الأنيميشن ──────────────────────────────────
    Future.delayed(const Duration(milliseconds: 200), () {
      _scaleController.forward();
      _fadeController.forward();
    });

    Future.delayed(const Duration(milliseconds: 1400), () {
      _dotsController.forward();
      _dotsTimer = Timer.periodic(const Duration(milliseconds: 1200), (_) {
        if (mounted) setState(() => _activeDot = (_activeDot + 1) % 3);
      });
    });

    // انتقال تلقائي بعد 4.2 ثانية
    Future.delayed(const Duration(milliseconds: 4200), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const SignInPage()),
        );
      }
    });
  }

  @override
  void dispose() {
    _dotsTimer.cancel();
    _pulseController.dispose();
    _fadeController.dispose();
    _scaleController.dispose();
    _rippleController.dispose();
    _dotsController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget buildBody(BuildContext context) {
    final appColors = Theme.of(context).extension<theme.AppColors>()!;

    return Container(
      width: double.infinity,
      height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [appColors.gradientStart, appColors.gradientEnd],
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // ── دوائر زينة في الخلفية ───────────────────
            _buildBackgroundDecoration(),

            // ── حلقات التموج ───────────────────────────
            AnimatedBuilder(
              animation: _rippleAnimation,
              builder: (_, __) => _buildRippleRings(),
            ),

            // ── Glow خلف الأيقونة ───────────────────────
            AnimatedBuilder(
              animation: _glowAnimation,
              builder: (_, __) => Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.surface.withValues(
                        alpha: 0.06 + _glowAnimation.value * 0.07,
                      ),
                      blurRadius: 80 + _glowAnimation.value * 30,
                      spreadRadius: 10,
                    ),
                  ],
                ),
              ),
            ),

            // ── المحتوى المركزي ─────────────────────────
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 2),

                // الأيقونة
                AnimatedBuilder(
                  animation: Listenable.merge([
                    _scaleAnimation,
                    _logoFadeAnimation,
                    _pulseAnimation,
                  ]),
                  builder: (_, __) => Opacity(
                    opacity: _logoFadeAnimation.value,
                    child: Transform.scale(
                      scale:
                          _scaleAnimation.value *
                          (_dotsController.isCompleted
                              ? _pulseAnimation.value
                              : 1.0),
                      child: _buildLogoContainer(),
                    ),
                  ),
                ),

                AppSpacing.instance.verticalXL,

                // النص
                SlideTransition(
                  position: _textSlideAnimation,
                  child: FadeTransition(
                    opacity: _textFadeAnimation,
                    child: _buildText(),
                  ),
                ),

                const Spacer(flex: 2),

                // النقاط
                FadeTransition(
                  opacity: _dotsAnimation,
                  child: _buildDotsIndicator(),
                ),

                AppSpacing.instance.verticalXXL,
              ],
            ),
          ],
        ),
    );
  }

  // ── أيقونة مربعة rounded (التصميم الجديد) ────────────────
  Widget _buildLogoContainer() {
    return Container(
      width: 92,
      height: 92,
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.20),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: AppColors.surface.withValues(alpha: 0.28),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 30,
            spreadRadius: 0,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: AppColors.surface.withValues(alpha: 0.10),
            blurRadius: 40,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Center(
        child: CustomPaint(
          size: const Size(48, 32),
          painter: _PulseWavePainter(),
        ),
      ),
    );
  }

  // ── نص Spine AI ───────────────────────────────────────────
  Widget _buildText() {
    return Column(
      children: [
        const Text(
          'Spine AI',
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w700,
            color: AppColors.surface,
            letterSpacing: 0.5,
            height: 1.1,
          ),
        ),
        AppSpacing.instance.verticalSM,
        Text(
          'Intelligent Spine Health',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w400,
            color: AppColors.surface.withValues(alpha: 0.82),
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }

  // ── نقاط متحركة ───────────────────────────────────────────
  Widget _buildDotsIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        final isActive = index == _activeDot;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.surface
                : AppColors.surface.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }

  // ── دوائر زينة في الخلفية ────────────────────────────────
  Widget _buildBackgroundDecoration() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned(
          top: -80,
          right: -80,
          child: Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surface.withValues(alpha: 0.05),
            ),
          ),
        ),
        Positioned(
          bottom: -60,
          left: -60,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surface.withValues(alpha: 0.05),
            ),
          ),
        ),
        Container(
          width: 360,
          height: 360,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.surface.withValues(alpha: 0.03),
          ),
        ),
      ],
    );
  }

  // ── حلقات التموج ─────────────────────────────────────────
  Widget _buildRippleRings() {
    return Stack(
      alignment: Alignment.center,
      children: List.generate(3, (index) {
        final delay = index * 0.33;
        double progress = (_rippleAnimation.value - delay) % 1.0;
        if (progress < 0) progress += 1.0;

        final size = 140.0 + (progress * 140.0);
        final opacity = (1.0 - progress) * 0.18;

        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.surface.withValues(alpha: opacity),
              width: 1.5,
            ),
          ),
        );
      }),
    );
  }
}

// ── رسام موجة النبض ───────────────────────────────────────
class _PulseWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.surface
      ..strokeWidth = 2.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    final w = size.width;
    final h = size.height;
    final mid = h / 2;

    final path = Path()
      ..moveTo(0, mid)
      ..lineTo(w * 0.20, mid)
      ..lineTo(w * 0.32, mid * 0.15)
      ..lineTo(w * 0.42, h * 0.90)
      ..lineTo(w * 0.52, mid * 0.30)
      ..lineTo(w * 0.62, mid)
      ..lineTo(w, mid);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}
