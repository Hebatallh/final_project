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

class SignInPage extends StatelessWidget {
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
          AuthForm(
            emailController: TextEditingController(),
            passwordController: TextEditingController(),
            onForgotPassword: () {},
          ),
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
