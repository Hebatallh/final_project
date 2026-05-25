import'dart:async';
import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_gradients.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/shared/widgets/buttons/base_page.dart';
import 'package:finalproject/features/auth/presentation/pages/login_page.dart';
// import 'package:finalproject/features/auth/presentation/pages/home_page.dart';
// import 'package:finalproject/features/auth/presentation/pages/admin_dashboard.dart';
import 'package:finalproject/features/auth/presentation/controller/auth_services.dart';

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> with TickerProviderStateMixin {
  late final AnimationController _progressController;
  late final Animation<double> _progressAnimation;
  final IAuthService _authService = FirebaseAuthService();

  @override
  void initState() {
    super.initState();

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );
    
    _progressAnimation = CurvedAnimation(
      parent: _progressController,
      curve: Curves.easeInOut,
    );
    
    _progressController.forward();

    _progressController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _checkAuthState();
      }
    });
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
  }

  Future<void> _checkAuthState() async {
    final user = _authService.currentUser;

    if (user == null) {
      if (!mounted) return;
      _navigateTo(const LoginPage());
      return;
    }

    final isAdmin = await _authService.isAdmin();
    if (!mounted) return; // تحقق من وجود الصفحة بعد عملية الـ await

    if (isAdmin) {
      // _navigateTo(const AdminDashboard());
      _navigateTo(const LoginPage());

    } else {
      // _navigateTo(const HomePage());
       _navigateTo(const LoginPage());

    }
  }

  // إضافة الانتقال الناعم (PageRouteBuilder)
  void _navigateTo(Widget page) {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 9800),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _LoadingView(progressAnimation: _progressAnimation);
  }
}

class _LoadingView extends BasePage {
  final Animation<double> progressAnimation;

  const _LoadingView({required this.progressAnimation});

  @override
  String get screenTitle => '';
  @override
  bool get hasAppBar => false;
  @override
  bool get useAnimationBackground => false;
  @override
  Color get backgroundColor => Colors.transparent;
  @override 
  bool get extendBodyBehindSafeArea => false;
  @override
  Widget buildBody(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppGradients.loadingBackgroundGradient,
        image: const DecorationImage(
          image: AssetImage('assets/backgrounds/backgroundLoading.jpg'),
          fit: BoxFit.cover,
          opacity: 0.3,
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              Image.asset('assets/logos/spine_shield.png', height: 120, width: 120),
              AppSpacing.instance.verticalLG,
              Text('Posture & Spine\nDiagnosis', textAlign: TextAlign.center, style: AppTextStyles.instance.loadingTitle),
              AppSpacing.instance.verticalSM,
              Text('Powered by LiDAR & AI', style: AppTextStyles.instance.loadingSubtitle),
              const Spacer(flex: 2),
    // استخدام AnimatedBuilder لتحديث قيمة الدائرة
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
                      valueColor: const AlwaysStoppedAnimation<Color>(AppColors.loadingProgressValue),
                    ),
                  );
                },
              ),
              
              AppSpacing.instance.verticalXL,
              Text('Please wait...', style: AppTextStyles.instance.loadingStatus),
              AppSpacing.instance.verticalLG,
              Text('v 0.9 BETA', style: AppTextStyles.instance.loadingVersion),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}