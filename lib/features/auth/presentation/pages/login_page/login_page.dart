<<<<<<< HEAD
=======
import 'package:finalproject/features/auth/presentation/pages/home_page.dart';
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/app_gradients.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_page/auth_shell.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_form.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_footer.dart';
import 'package:finalproject/shared/widgets/buttons/app_bottom_nav.dart';
import 'package:finalproject/shared/widgets/buttons/social_login_button.dart';
import 'package:finalproject/features/auth/presentation/pages/intro/intro_page.dart';
import 'package:finalproject/features/auth/presentation/pages/Register_page/sign_up.dart';

<<<<<<< HEAD
class SignInPage extends StatelessWidget {
=======
import 'package:finalproject/features/auth/presentation/controller/login_controller.dart';
import 'package:finalproject/features/auth/presentation/controller/auth_results.dart';

// ✅ استيراد صفحة التحليل + المخزن المؤقت للصور
import 'package:finalproject/features/auth/presentation/pages/progress_tracking_screen.dart';
import '../../../../scan/presentation/pages/camera_view_screen.dart'; // حيث يوجد PendingAnalysis

// ✅ استيراد صفحة الـ Dashboard للأدمن
import 'package:finalproject/features/auth/presentation/pages/intelligence_screen/intelligence_center_screen.dart'; // عدّل المسار حسب مشروعك

class SignInPage extends AuthPage {
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
  const SignInPage({super.key});

  void _navigateToSignUp(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const SignUpPage(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutCubic;
          var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }
Future<void> _handleSuccessfulLogin(
  BuildContext context,
  LoginController controller,
) async {
  if (!context.mounted) return;

  try {
    final bool isAdmin = await controller.isAdmin();
    if (!context.mounted) return;
    if (isAdmin) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const IntelligenceCenterScreen()),
      );
      return;
    }
  } catch (e) {
    // في حالة خطأ، تعامل كأنه مستخدم عادي
  }

  if (PendingAnalysis.hasPending) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const ProgressTrackingScreen()),
    );
  } else {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppGradients.authBackground,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.instance.lg,
              vertical: AppSpacing.instance.xxl,
            ),
            child: _buildBody(context)
                .animate()
                .fadeIn(duration: 500.ms)
                .slideY(
                  begin: 0.05,
                  end: 0,
                  duration: 700.ms,
                  curve: Curves.easeOutCubic,
                ),
          ),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return AuthShell(
      title: "Welcome Back",
      subtitle: "Sign in to continue your journey",
      selectedIndex: 0,
      onTabChanged: (index) {
        if (index == 1) {
          _navigateToSignUp(context);
        }
      },
      child: Column(
        children: [
<<<<<<< HEAD
=======
          /// 🔥 FORM
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
          AuthForm(
            emailController: TextEditingController(),
            passwordController: TextEditingController(),
            onForgotPassword: () {},
          ),
<<<<<<< HEAD
          AppSpacing.instance.verticalButtonToFooterGap,
          PrimaryButton(
            text: 'Sign In',
            icon: Icons.arrow_forward_rounded,
            isLoading: false,
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const IntroPage()),
              );
            },
          ).animate(delay: 550.ms)
           .slideY(begin: 0.4, end: 0, duration: 700.ms, curve: Curves.easeOutBack)
           .fadeIn(duration: 500.ms),
          AppSpacing.instance.verticalButtonToFooterGap,
          _buildDivider().animate(delay: 650.ms).fadeIn(duration: 500.ms),
=======

          AppSpacing.instance.verticalXL,

          /// 🔥 BUTTON
          AppAnimations.buttonAnimation(
            child: PrimaryButton(
              text: controller.isLoading ? 'Signing in...' : 'Sign In',
              icon: Icons.arrow_forward_ios_rounded,
              onPressed: controller.isLoading
                  ? null
                  : () async {
                      final result = await controller.login(
                        controller.emailController.text.trim(),
                        controller.passwordController.text,
                      );

                      if (!context.mounted) return;

                      result.when(
                        initial: () {},
                        loading: () {},

                        // ✅ نجاح تسجيل الدخول → نحدد الوجهة
                        success: (user) async {
                          await _handleSuccessfulLogin(context, controller);
                        },

                        failure: (message, code) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(message)),
                          );
                        },
                        validating: (message) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(message)),
                          );
                        },
                        unauthenticated: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Not authenticated"),
                            ),
                          );
                        },
                        emailVerificationRequired: (message) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(message)),
                          );
                        },
                        info: (message) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(message)),
                          );
                        },
                      );
                    },
            ),
          ),

          AppSpacing.instance.verticalMD,

          /// Error UI
          if (controller.state is AuthFailure)
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                (controller.state as AuthFailure).message,
                style: const TextStyle(color: Colors.red),
              ),
            ),

>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
          AppSpacing.instance.verticalLG,
          _buildSocialButtons().animate(delay: 700.ms)
                               .slideY(begin: 0.2, end: 0, duration: 600.ms, curve: Curves.easeOut)
                               .fadeIn(duration: 500.ms),
          const SizedBox(height: 40),
          AuthFooter(
            text: "Don't have an account? ",
            actionText: "Sign Up",
            onTap: () => _navigateToSignUp(context),
          ).animate(delay: 750.ms).fadeIn(duration: 500.ms),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        const Expanded(child: Divider(color: AppColors.border, thickness: 1)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.instance.md),
          child: Text(
            "or continue with",
            style: AppTextStyles.instance.divider,
          ),
        ),
        const Expanded(child: Divider(color: AppColors.border, thickness: 1)),
      ],
    );
  }

  Widget _buildSocialButtons() {
    return Row(
      children: [
        Expanded(
          child: SocialLoginButton(
            icon: Icons.g_mobiledata_rounded,
            tooltip: 'Google',
            onPressed: () {},
          ),
        ),
        AppSpacing.instance.horizontalMD,
        Expanded(
          child: SocialLoginButton(
            icon: Icons.apple_rounded,
            tooltip: 'Apple',
            onPressed: () {},
          ),
        ),
      ],
    );
  }
}
