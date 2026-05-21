import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/features/auth/presentation/controller/register_controller.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_page.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_page_header.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_footer.dart';
import 'package:finalproject/features/auth/presentation/widgets/register_form.dart';
import 'package:finalproject/shared/widgets/buttons/app_button.dart';
import 'package:finalproject/shared/widgets/cards/glass_card.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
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

    // 🔥 التعديل هنا: تمرير confirmPassword إلى الـ controller
    final error = await _controller.register(
      name: _nameController.text,
      email: _emailController.text,
      password: _passwordController.text,
      confirmPassword: _confirmPasswordController.text, // الحقل الجديد المضاف
    );

    if (!mounted) return;

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error,
            style: AppTextStyles.instance.bodyMedium.copyWith(
              color: AppColors.white,
            ),
          ),
          backgroundColor: AppColors.heatRed,
        ),
      );
    } else {
      // Success – navigate back to login
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Account created! Please verify your email.',
            style: AppTextStyles.instance.bodyMedium.copyWith(
              color: AppColors.white,
            ),
          ),
          backgroundColor: AppColors.primaryBlue,
        ),
      );
      Navigator.pop(context); // return to LoginPage
    }
  }

  void _goToLogin() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        return _RegisterView(
          controller: _controller,
          formKey: _formKey,
          nameController: _nameController,
          emailController: _emailController,
          passwordController: _passwordController,
          confirmPasswordController: _confirmPasswordController,
          onRegister: _register,
          onLogin: _goToLogin,
        );
      },
    );
  }
}

class _RegisterView extends AuthPage {
  final RegisterController controller;
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final VoidCallback onRegister;
  final VoidCallback onLogin;

  const _RegisterView({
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
  bool get useAnimationBackground => true;

  @override
  Widget buildAuthBody(BuildContext context) {
    return Column(
      children: [
 const AuthPageHeader(
          subtitle: 'Create New Account',
          logoSize: 110,
        ),
        AppSpacing.instance.verticalLG,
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
              AppSpacing.instance.verticalLG,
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
        AppSpacing.instance.verticalLG,
        AuthFooter(
          text: 'Already have an account?',
          actionText: 'Login',
          onTap: onLogin,
        ),
      ],
    );
  }
}