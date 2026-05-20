import 'package:flutter/material.dart';

import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart';

import 'package:finalproject/features/auth/presentation/controller/auth_validators.dart';
import 'package:finalproject/features/auth/presentation/controller/login_controller.dart';

import 'package:finalproject/features/auth/presentation/pages/register_screen.dart';
import 'package:finalproject/features/auth/presentation/pages/onboding_screen.dart';

import 'package:finalproject/features/auth/presentation/widgets/auth_footer.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_form.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_page.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_page_header.dart';

import 'package:finalproject/shared/widgets/buttons/app_button.dart';
import 'package:finalproject/shared/widgets/buttons/fingerprint_button.dart';

import 'package:finalproject/shared/widgets/cards/glass_card.dart';
import 'package:finalproject/shared/widgets/dividers/or_divider.dart';

import 'package:finalproject/shared/widgets/Links/fogot_password.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final LoginController _controller = LoginController();

  final GlobalKey<FormState> _formKey =
      GlobalKey<FormState>();

  final TextEditingController _emailController =
      TextEditingController();

  final TextEditingController _passwordController =
      TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();

    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final success = await _controller.login(
      email: _emailController.text,
      password: _passwordController.text,
    );

    if (!mounted) return;

    if (success) {
      _openIntro();
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Login failed. Please try again.',
          style:
              AppTextStyles.instance.bodyMedium.copyWith(
            color: AppColors.white,
          ),
        ),
      ),
    );
  }

  void _openSignup() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const RegisterPage(),
      ),
    );
  }

  void _openIntro() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const OnboardingScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        return _LoginView(
          controller: _controller,
          formKey: _formKey,
          emailController: _emailController,
          passwordController: _passwordController,
          onSubmit: _submit,
          onGuest: _openIntro,
          onSignup: _openSignup,
        );
      },
    );
  }
}

class _SocialCircle extends StatelessWidget {
  final IconData icon;
  final Color color;

  const _SocialCircle({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: () {},
        customBorder: const CircleBorder(),
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(icon, color: color, size: 22),
        ),
      ),
    );
  }
}

class _LoginView extends AuthPage {
  final LoginController controller;

  final GlobalKey<FormState> formKey;

  final TextEditingController emailController;
  final TextEditingController passwordController;

  final VoidCallback onSubmit;
  final VoidCallback onGuest;
  final VoidCallback onSignup;

  const _LoginView({
    required this.controller,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.onSubmit,
    required this.onGuest,
    required this.onSignup,
  });

  @override
  bool get useAnimationBackground => true;

  @override
  double get blurSigmaX => 20;

  @override
  bool get showRive => false;

  @override
  Widget buildAuthBody(BuildContext context) {
    return Column(
      children: [
        const AuthPageHeader(
          subtitle: 'Welcome Back',
        ),

        AppSpacing.instance.verticalXS,

        Padding(
          padding: AppSpacing.instance.only(
            top: AppSpacing.instance.xl,
            bottom: AppSpacing.instance.xl,
          ),

          child: GlassCard(
            child: Column(
              children: [
                AuthForm(
                  formKey: formKey,
                  emailController: emailController,
                  passwordController:
                      passwordController,
                  isObscured:
                      controller.isObscured,
                  onTogglePassword:
                      controller.togglePassword,
                  emailValidator:
                      AuthValidators.email,
                  passwordValidator:
                      AuthValidators.password,
                ),

                AppSpacing.instance.verticalSM,

                ForgotPassword(
                  onTap: () {},
                ),

                AppSpacing.instance.verticalXS,

                AppButton(
                  text: 'Sign In',
                  icon: Icons.arrow_forward,
                  isLoading:
                      controller.isLoading,
                  isDisabled:
                      controller.isLoading,
                  onTap: onSubmit,
                ),

                AppSpacing.instance.verticalXS,

                const OrDivider(),

                AppSpacing.instance.verticalXS,

                Row(
                  children: [
                    const FingerprintButton(),

                    AppSpacing
                        .instance.horizontalXS,

                    Expanded(
                      child: AppButton(
                        text:
                            'Continue as Guest',
                        icon:
                            Icons.person_outline,
                        iconBefore: true,
                        onTap: onGuest,
                      ),
                    ),
                  ],
                ),

                AppSpacing.instance.verticalSM,

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [
                    _SocialCircle(
                      icon: Icons.g_mobiledata,
                      color: const Color(0xFFDB4437),
                    ),
                    AppSpacing
                        .instance.horizontalMD,
                    _SocialCircle(
                      icon: Icons.facebook_rounded,
                      color: const Color(0xFF1877F2),
                    ),
                    AppSpacing
                        .instance.horizontalMD,
                    _SocialCircle(
                      icon: Icons.code_rounded,
                      color: Colors.black,
                    ),
                  ],
                ),

                AppSpacing.instance.verticalXS,

                AuthFooter(
                  text: "Don't have an account?",
                  actionText: 'Create account',
                  onTap: onSignup,
                ),
              ],
            ),
          ),
        ),

        AppSpacing.instance.verticalXS,
      ],
    );
  }
}