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
  late final LoginController _controller;
  late final GlobalKey<FormState> _formKey;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  
  // Focus nodes to manage keyboard navigation
  late final FocusNode _emailFocus;
  late final FocusNode _passwordFocus;

  bool _isRememberMe = false;

  @override
  void initState() {
    super.initState();
    _controller = LoginController();
    _formKey = GlobalKey<FormState>();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _emailFocus = FocusNode();
    _passwordFocus = FocusNode();
  }

  @override
  void dispose() {
    _controller.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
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
      _navigateToOnboarding();
      return;
    }

    // Show Snackbar with custom styling
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.heatRed,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: AppColors.white),
            AppSpacing.instance.horizontalSM,
            Expanded(
              child: Text(
                'Invalid email or password. Please try again.',
                style: AppTextStyles.instance.bodySmall.copyWith(color: AppColors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToOnboarding() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const OnboardingScreen()),
    );
  }

  void _navigateToRegister() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const RegisterPage()),
    );
  }

  void _navigateToForgotPassword() {
    // TODO: Implement navigation to Forgot Password screen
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
          isRememberMe: _isRememberMe,
          onRememberMeChanged: (val) => setState(() => _isRememberMe = val ?? false),
          onSubmit: _submit,
          onGuest: _navigateToOnboarding,
          onSignup: _navigateToRegister,
          onForgotPassword: _navigateToForgotPassword,
        );
      },
    );
  }
}

// ----------------------------------------
// Professional Widget Layout
// ----------------------------------------

class _LoginView extends AuthPage {
  final LoginController controller;
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool isRememberMe;
  final ValueChanged<bool?> onRememberMeChanged;
  final VoidCallback onSubmit;
  final VoidCallback onGuest;
  final VoidCallback onSignup;
  final VoidCallback onForgotPassword;

  const _LoginView({
    required this.controller,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.isRememberMe,
    required this.onRememberMeChanged,
    required this.onSubmit,
    required this.onGuest,
    required this.onSignup,
    required this.onForgotPassword,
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
        const AuthPageHeader(subtitle: 'Welcome Back'),
        
        AppSpacing.instance.verticalXL,

        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Form Fields
                  AuthForm(
                    formKey: formKey,
                    emailController: emailController,
                    passwordController: passwordController,
                    isObscured: controller.isObscured,
                    onTogglePassword: controller.togglePassword,
                    emailValidator: AuthValidators.email,
                    passwordValidator: AuthValidators.password,
                  ),

                  AppSpacing.instance.verticalMD,

                  // Remember Me & Forgot Password Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            height: 24,
                            width: 24,
                            child: Checkbox(
                              value: isRememberMe,
                              onChanged: onRememberMeChanged,
                              activeColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                          AppSpacing.instance.horizontalXS,
                          Text(
                            'Remember me',
                            style: AppTextStyles.instance.bodySmall.copyWith(
                              color: AppColors.mediumGray,
                            ),
                          ),
                        ],
                      ),
                      ForgotPassword(
                        onTap: onForgotPassword,
                      ),
                    ],
                  ),

                  AppSpacing.instance.verticalXL,

                  // Main Action Button
                  AppButton(
                    text: 'Sign In',
                    icon: Icons.arrow_forward,
                    isLoading: controller.isLoading,
                    isDisabled: controller.isLoading,
                    onTap: onSubmit,
                  ),

                  AppSpacing.instance.verticalXL,

                  const OrDivider(),

                  AppSpacing.instance.verticalMD,

                  // Secondary Actions (Fingerprint & Guest)
                  Row(
                    children: [
                      const FingerprintButton(),
                      AppSpacing.instance.horizontalXS,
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

                  AppSpacing.instance.verticalXL,

                  // Social Login Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _SocialCircle(
                        icon: Icons.g_mobiledata,
                        color: const Color(0xFFDB4437),
                      ),
                      AppSpacing.instance.horizontalMD,
                      _SocialCircle(
                        icon: Icons.facebook_rounded,
                        color: const Color(0xFF1877F2),
                      ),
                      AppSpacing.instance.horizontalMD,
                      _SocialCircle(
                        icon: Icons.apple,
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
        ),

        AppSpacing.instance.verticalXS,
      ],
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