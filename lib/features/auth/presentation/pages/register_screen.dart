import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/features/auth/presentation/controller/register_controller.dart';
import 'package:finalproject/features/auth/presentation/pages/intro_page.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_footer.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_page.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_page_header.dart';
import 'package:finalproject/features/auth/presentation/widgets/register_form.dart';
import 'package:finalproject/shared/widgets/buttons/app_button.dart';
import 'package:finalproject/shared/widgets/cards/glass_card.dart';
import 'package:flutter/material.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _controller = RegisterController();
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    FocusScope.of(context).unfocus();

    if (!(_formKey.currentState?.validate() ?? false)) return;

    final success = await _controller.register();
    if (success && mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const IntroPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return _SignupView(
          controller: _controller,
          formKey: _formKey,
          nameController: _nameController,
          emailController: _emailController,
          passwordController: _passwordController,
          confirmPasswordController: _confirmPasswordController,
          onRegister: _register,
          onLogin: () => Navigator.pop(context),
        );
      },
    );
  }
}

class _SignupView extends AuthPage {
  final RegisterController controller;
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final VoidCallback onRegister;
  final VoidCallback onLogin;

  const _SignupView({
    required this.controller,
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.onRegister,
    required this.onLogin,
  });

  @override
  Widget buildAuthBody(BuildContext context) {
    return Column(
      children: [
        const AuthPageHeader(subtitle: 'Create New Account', logoSize: 110),
        const SizedBox(height: 30),
        GlassCard(
          child: Column(
            children: [
              RegisterForm(
                formKey: formKey,
                controller: controller,
                nameController: nameController,
                emailController: emailController,
                passwordController: passwordController,
                confirmPasswordController: confirmPasswordController,
              ),
              const SizedBox(height: 30),
              AppButton(
                text: 'Sign Up',
                icon: Icons.person_add_alt_1,
                isLoading: controller.isLoading,
                isDisabled: controller.isLoading,
                onTap: onRegister,
              ),
            ],
          ),
        ),
        SizedBox(height: AppSpacing.lg),
        AuthFooter(
          text: 'Already have an account?',
          actionText: 'Login',
          onTap: onLogin,
        ),
      ],
    );
  }
}
