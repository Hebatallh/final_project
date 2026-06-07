import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/app_animations.dart';

import 'package:finalproject/features/auth/presentation/widgets/auth_page/auth_shell.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_form.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_footer.dart';
import 'package:finalproject/features/auth/presentation/controller/login_controller.dart';
import 'package:finalproject/features/auth/presentation/controller/auth_results.dart';

import 'package:finalproject/shared/widgets/buttons/app_bottom_nav.dart';
import 'package:finalproject/shared/widgets/buttons/social_login_button.dart';
import 'package:finalproject/shared/widgets/pages/base_page.dart';

import 'package:finalproject/features/auth/presentation/pages/Register_page/sign_up.dart';
import 'package:finalproject/features/auth/presentation/pages/intelligence_screen/intelligence_center_screen.dart';
import 'package:finalproject/features/auth/presentation/pages/progress_tracking_screen.dart';
import 'package:finalproject/features/scan/presentation/pages/camera_view_screen.dart';
import 'package:finalproject/shared/widgets/navigation/main_shell.dart';

class SignInPage extends BasePageStateful {
  const SignInPage({super.key});

  @override
  bool get useBackgroundGradient => true;
  @override
  bool get usePageAnimation => true;

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends BasePageState<SignInPage> {
  late final LoginController controller;

  // ─── Lifecycle ───────────────────────────────────────────
  @override
  void initState() {
    super.initState();
    controller = LoginController();
    controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  // ─── Navigation ──────────────────────────────────────────
  void _navigateToSignUp(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const SignUpPage(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutCubic;
          final tween = Tween(
            begin: begin,
            end: end,
          ).chain(CurveTween(curve: curve));
          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  // ─── Post-login routing ───────────────────────────────────
  Future<void> _handleSuccessfulLogin(BuildContext context) async {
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

    if (!context.mounted) return;

    if (PendingAnalysis.hasPending) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ProgressTrackingScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainShell()),
      );
    }
  }

  // ─── Build ────────────────────────────────────────────────
  @override
  Widget buildBody(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.instance.lg,
        vertical: AppSpacing.instance.xxl,
      ),
      child: AuthShell(
        title: "Welcome Back",
        subtitle: "Sign in to continue your journey",
        selectedIndex: 0,
        onTabChanged: (index) {
          if (index == 1) _navigateToSignUp(context);
        },
        child: Column(
        children: [
          /// Form
          AuthForm(
            emailController: controller.emailController,
            passwordController: controller.passwordController,
            onForgotPassword: () {},
          ),

          AppSpacing.instance.verticalButtonToFooterGap,

          /// Sign In Button
          AppAnimations.buttonAnimation(
                child: PrimaryButton(
                  text: controller.isLoading ? 'Signing in...' : 'Sign In',
                  icon: Icons.arrow_forward_ios_rounded,
                  isLoading: controller.isLoading,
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

                            // ✅ نجاح → نحدد الوجهة
                            success: (user) async {
                              await _handleSuccessfulLogin(context);
                            },

                            failure: (message, code) {
                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(SnackBar(content: Text(message)));
                            },
                            validating: (message) {
                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(SnackBar(content: Text(message)));
                            },
                            unauthenticated: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Not authenticated"),
                                ),
                              );
                            },
                            emailVerificationRequired: (message) {
                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(SnackBar(content: Text(message)));
                            },
                            info: (message) {
                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(SnackBar(content: Text(message)));
                            },
                          );
                        },
                ),
              )
              .animate(delay: 550.ms)
              .slideY(
                begin: 0.4,
                end: 0,
                duration: 700.ms,
                curve: Curves.easeOutBack,
              )
              .fadeIn(duration: 500.ms),

          AppSpacing.instance.verticalMD,

          /// Error UI
          if (controller.state is AuthFailure)
            Padding(
              padding: const EdgeInsets.all(AppSpacing.smValue),
              child: Text(
                (controller.state as AuthFailure).message,
                style: const TextStyle(color: Colors.red),
              ),
            ),

          AppSpacing.instance.verticalButtonToFooterGap,

          _buildDivider().animate(delay: 650.ms).fadeIn(duration: 500.ms),

          AppSpacing.instance.verticalLG,

          /// Social Buttons
          _buildSocialButtons()
              .animate(delay: 700.ms)
              .slideY(
                begin: 0.2,
                end: 0,
                duration: 600.ms,
                curve: Curves.easeOut,
              )
              .fadeIn(duration: 500.ms),

          const SizedBox(height: 40),

          AuthFooter(
            text: "Don't have an account? ",
            actionText: "Sign Up",
            onTap: () => _navigateToSignUp(context),
          ).animate(delay: 750.ms).fadeIn(duration: 500.ms),
        ],
      ),
      ),
    );
  }

  // ─── Divider ──────────────────────────────────────────────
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

  // ─── Social Buttons ───────────────────────────────────────
  Widget _buildSocialButtons() {
    return Row(
      children: [
        Expanded(
          child: SocialLoginButton(
            iconPath: 'assets/icons/google_logo.png',
            tooltip: 'Google',
            onPressed: () {},
          ),
        ),
        AppSpacing.instance.horizontalMD,
        Expanded(
          child: SocialLoginButton(
            iconPath: 'assets/icons/apple_logo.png',
            tooltip: 'Apple',
            onPressed: () {},
          ),
        ),
      ],
    );
  }
}
