import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart';

import 'package:finalproject/features/auth/presentation/controller/auth_results.dart';
import 'package:finalproject/features/auth/presentation/controller/auth_validators.dart';
import 'package:finalproject/features/auth/presentation/controller/login_controller.dart';

import 'package:finalproject/features/auth/presentation/widgets/auth_footer.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_form.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_page.dart';
import 'package:finalproject/shared/widgets/cards/glass_card.dart';
import 'package:finalproject/shared/widgets/buttons/app_bottom_nav.dart'; // تأكد من استيراد الزر
import 'package:finalproject/shared/widgets/dividers/or_divider.dart';
import 'package:finalproject/shared/widgets/buttons/social_login_button.dart';
import 'auth_header_login.dart';

import 'package:finalproject/features/auth/presentation/pages/intro/intro_page1.dart';

/// ==========================================================
/// Login Page
/// ==========================================================
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<LoginController>(
      create: (_) => LoginController(),
      // إزالة الـ const هنا ضروري للسماح للـ Consumer بتحديث الصفحة
      child: const LoginView(),
    );
  }
}

/// ==========================================================
/// Login View
/// ==========================================================
class LoginView extends AuthPage {
  const LoginView({super.key});

  @override
  bool get useBackgroundGradient => false;

  @override
  String? get backgroundImagePath => null;

  @override
  EdgeInsets get authPadding => EdgeInsets.symmetric(
    horizontal: AppSpacing.instance.lg,
    vertical: AppSpacing.instance.xl,
  );

  @override
  Widget buildAuthBody(BuildContext context) {
    return Consumer<LoginController>(
      builder: (context, controller, child) {
        _listenToAuthState(context, controller);
        return _LoginForm(controller: controller);
      },
    );
  }

  /// ==========================================================
  /// State Listener (تم تحديثه لنمط Pattern Matching الآمن)
  /// ==========================================================
  void _listenToAuthState(BuildContext context, LoginController controller) {
    final state = controller.state;

    switch (state) {
      case AuthSuccess():
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Navigator.pushReplacementNamed(context, '/IntroPage');
        });
        break;

      case AuthFailure(message: final msg):
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              backgroundColor: Colors.red.shade400,
              content: Text(msg),
            ),
          );
          controller.resetState();
        });
        break;

      case AuthEmailVerificationRequired(message: final msg):
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              backgroundColor: Colors.orange.shade800,
              content: Text(msg),
            ),
          );
          controller.resetState();
        });
        break;

      default:
        break;
    }
  }
}

/// ==========================================================
/// Login Form
/// ==========================================================
class _LoginForm extends StatefulWidget {
  const _LoginForm({required this.controller});
  final LoginController controller;

  @override
  State<_LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<_LoginForm> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool rememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    await widget.controller.login(email, password);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const AuthPageHeader(
          title: 'Welcome Back',
          subtitle:
              'Log in to track your posture analytics and AI health insights.',
          illustrationPath: 'assets/images/spine_illustration.png',
        ),
        AppSpacing.instance.verticalXL,
        PremiumGlassCard(
          child: Column(
            children: [
              AuthForm(
                formKey: _formKey,
                emailController: _emailController,
                passwordController: _passwordController,
                isObscured: widget.controller.isObscured,
                onTogglePassword: widget.controller.togglePassword,
                emailValidator: AuthValidators.loginEmail,
                passwordValidator: AuthValidators.loginPassword,
              ),
              AppSpacing.instance.verticalMD,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: rememberMe,
                        onChanged: (v) => setState(() => rememberMe = v!),
                        activeColor: AppColors.primaryBlue,
                      ),
                      Text(
                        'Remember me',
                        style: AppTextStyles.instance.bodySmall,
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'Forgot Password?',
                      style: AppTextStyles.instance.bodySmall.copyWith(
                        color: AppColors.primaryBlue,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              AppSpacing.instance.verticalLG,
              AuthPrimaryButton(
                text: 'Sign In',
                isLoading: widget.controller.isLoading,
                // onPressed: _handleLogin,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => IntroPage1()),
                  );
                },
              ),
            ],
          ),
        ),
        AppSpacing.instance.verticalLG,
        const OrDivider(),
        AppSpacing.instance.verticalLG,
        SocialLoginButton(
          label: 'Continue with Google',
          iconPath: 'assets/icons/google_logo.png',
          onTap: () {},
        ),
        AppSpacing.instance.verticalSM,
        SocialLoginButton(
          label: 'Continue with Apple',
          iconPath: 'assets/icons/apple_logo.png',
          onTap: () {},
        ),
        AppSpacing.instance.verticalXL,
        AuthFooter(
          text: "Don't have an account? ",
          actionText: 'Create a new account',
          onTap: () {},
        ),
      ],
    );
  }
}
