import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/features/auth/presentation/controller/auth_validators.dart';
import 'package:finalproject/features/auth/presentation/controller/login_controller.dart';
import 'package:finalproject/features/auth/presentation/pages/register_screen.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_footer.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_form.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_page.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_page_header.dart';
import 'package:finalproject/features/auth/presentation/widgets/fingerprint_button.dart';
import 'package:finalproject/shared/widgets/buttons/app_button.dart';
import 'package:finalproject/shared/widgets/cards/glass_card.dart';
import 'package:finalproject/shared/widgets/dividers/or_divider.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _controller = LoginController();
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();

    if (!(_formKey.currentState?.validate() ?? false)) return;

    final success = await _controller.login(
      email: _emailController.text,
      password: _passwordController.text,
    );

    if (!mounted) return;

    if (success) {
      _openHome();
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Login failed. Please try again.')),
    );
  }

  void _openSignup() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SignupPage()),
    );
  }

  void _openHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const _HomePlaceholder()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return _LoginView(
          controller: _controller,
          formKey: _formKey,
          emailController: _emailController,
          passwordController: _passwordController,
          onSubmit: _submit,
          onGuest: _openHome,
          onSignup: _openSignup,
        );
      },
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
  Widget buildAuthBody(BuildContext context) {
    return Column(
      children: [
        const AuthPageHeader(subtitle: 'Welcome Back'),
        SizedBox(height: AppSpacing.xs),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: GlassCard(
            child: Column(
              children: [
                AuthForm(
                  formKey: formKey,
                  emailController: emailController,
                  passwordController: passwordController,
                  isObscured: controller.isObscured,
                  onTogglePassword: controller.togglePassword,
                  emailValidator: AuthValidators.email,
                  passwordValidator: AuthValidators.password,
                ),
                SizedBox(height: AppSpacing.sm),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      'Forgot password?',
                      style: AppTextStyles.small.copyWith(
                        color: AppColors.darkText.withValues(alpha: 0.4),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: AppSpacing.xs),
                AppButton(
                  text: 'Sign In',
                  icon: Icons.arrow_forward,
                  isLoading: controller.isLoading,
                  isDisabled: controller.isLoading,
                  onTap: onSubmit,
                ),
                SizedBox(height: AppSpacing.xs),
                const OrDivider(),
                SizedBox(height: AppSpacing.xs),
                Row(
                  children: [
                    const FingerprintButton(),
                    SizedBox(width: AppSpacing.xs),
                    Expanded(
                      child: AppButton(
                        text: 'Continue as Guest',
                        icon: Icons.person_outline,
                        iconBefore: true,
                        onTap: onGuest,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: AppSpacing.xs),
        AuthFooter(
          text: "Don't have an account?",
          actionText: 'Create account',
          onTap: onSignup,
        ),
      ],
    );
  }
}

class _HomePlaceholder extends StatelessWidget {
  const _HomePlaceholder();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Home Page')));
  }
}
