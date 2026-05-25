import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/shared/widgets/buttons/base_page.dart'; // تأكد من المسار الصحيح
import 'package:finalproject/features/auth/presentation/controller/auth_services.dart';
import 'package:finalproject/features/auth/presentation/controller/auth_results.dart';
import 'package:finalproject/features/auth/presentation/pages/login_page.dart';
// import 'package:finalproject/features/auth/presentation/pages/home_page.dart';
// import 'package:finalproject/features/auth/presentation/pages/admin_dashboard.dart';

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> with TickerProviderStateMixin {
  late final AnimationController _progressController;
  late final Animation<double> _progressAnimation;
  final IAuthService _authService = FirebaseAuthService();
  bool _isNavigationExecuted = false; // منع التنقل المتكرر

  @override
  void initState() {
    super.initState();

    // إعداد التحميل المتحرك (3 ثوانٍ)
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );
    _progressAnimation = CurvedAnimation(
      parent: _progressController,
      curve: Curves.easeInOut,
    );
    _progressController.forward();

    // الاستماع لتغيرات حالة المصادقة (Auth State Changes)
    _authService.authStateChanges.listen((result) {
      if (mounted && !_isNavigationExecuted) {
        _handleAuthResult(result);
      }
    });
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
  }

  // 🧠 التعامل مع نتيجة المصادقة
  void _handleAuthResult(AuthResult<User> result) {
    if (_isNavigationExecuted) return;

    if (result is AuthLoading<User>) {
      // لا تفعل شيء، نبقى في شاشة التحميل
      return;
    }

    if (result is AuthSuccess<User>) {
      _isNavigationExecuted = true;
      _checkAdminAndNavigate(result.data);
      return;
    }

    if (result is AuthFailure<User>) {
      _isNavigationExecuted = true;
      _navigateToLogin();
      return;
    }
  }

  // ✅ التحقق من الأدمن والتوجيه
  Future<void> _checkAdminAndNavigate(User user) async {
    try {
      final isAdmin = await _authService.isAdmin();
      if (!mounted) return;

      if (isAdmin) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            // pageBuilder: (_, __, ___) => const AdminDashboard(),
            pageBuilder: (_, __, ___) => const LoginPage(),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 500),
          ),
        );
      } else {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => const LoginPage(),
            // pageBuilder: (_, __, ___) => const HomePage(),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 8500),
          ),
        );
      }
    } catch (e) {
      debugPrint('Error checking admin: $e');
      if (!mounted) return;
      // توجيه لصفحة رئيسية كحل آمن في حالة حدوث خطأ
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const LoginPage(),
          // pageBuilder: (_, __, ___) => const HomePage(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 500),
        ),
      );
    }
  }

  void _navigateToLogin() {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const LoginPage(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _LoadingView(progressAnimation: _progressAnimation);
  }
}

// ==============================================================
// 🖥️ UI Layer: يرث من BasePage ويعتبر شاشة تحميل
// ==============================================================
class _LoadingView extends BasePage {
  final Animation<double> progressAnimation;

  const _LoadingView({required this.progressAnimation});

  @override
  bool get isLoader => true; // 🔥 تعطيل SafeArea تلقائياً

  @override
  Widget buildBody(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          // الشعار
          Image.asset(
            'assets/logos/spine_shield.png',
            height: 120,
            width: 120,
          ),
          AppSpacing.instance.verticalLG,
          // العنوان
          Text(
            'Posture & Spine\nDiagnosis',
            textAlign: TextAlign.center,
            style: AppTextStyles.instance.loadingTitle,
          ),
          AppSpacing.instance.verticalSM,
          // العنوان الفرعي
          Text(
            'Powered by LiDAR & AI',
            style: AppTextStyles.instance.loadingSubtitle,
          ),
          const Spacer(flex: 2),
          // مؤشر التحميل الدائري
          AnimatedBuilder(
            animation: progressAnimation,
            builder: (context, child) {
              return SizedBox(
                width: 80,
                height: 80,
                child: CircularProgressIndicator(
                  value: progressAnimation.value,
                  strokeWidth: 6,
                  strokeCap: StrokeCap.round,
                  backgroundColor: AppColors.loadingProgressTrack,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.loadingProgressValue,
                  ),
                ),
              );
            },
          ),
          AppSpacing.instance.verticalXL,
          // النص السفلي
          Text(
            'Please wait...',
            style: AppTextStyles.instance.loadingStatus,
          ),
          AppSpacing.instance.verticalLG,
          Text(
            'v 0.9 BETA',
            style: AppTextStyles.instance.loadingVersion,
          ),
          const Spacer(),
        ],
      ),
    );
  }
}