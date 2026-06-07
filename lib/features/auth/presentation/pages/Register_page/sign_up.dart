import 'package:finalproject/features/auth/presentation/pages/intro/intro_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:finalproject/core/theme/app_spacing.dart';

import 'package:finalproject/shared/widgets/buttons/app_bottom_nav.dart';

import 'package:finalproject/features/auth/presentation/widgets/auth_page/auth_tabs.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_footer.dart';
import 'package:finalproject/features/auth/presentation/controller/register_controller.dart';
import 'package:finalproject/features/auth/presentation/pages/login_page/login_page.dart';
import 'package:finalproject/features/auth/presentation/controller/auth_results.dart';
import 'package:finalproject/features/auth/presentation/widgets/register_form.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  late final RegisterController controller;
  bool obscurePassword        = true;
  bool obscureConfirmPassword = true;

  // ─── Lifecycle ───────────────────────────────────────────
  @override
  void initState() {
    super.initState();
    controller = RegisterController();
    controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  // ─── Navigation ──────────────────────────────────────────
  void _navigateToSignIn() {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else {
      // احتياطي إذا فتحت الصفحة بشكل مستقل بدون stack سابق
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const SignInPage(),
          transitionsBuilder:
              (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0);
            const end   = Offset.zero;
            const curve = Curves.easeInOutCubic;
            final tween = Tween(begin: begin, end: end)
                .chain(CurveTween(curve: curve));
            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 600),
        ),
      );
    }
  }

  // ─── Sign Up Handler ─────────────────────────────────────
  Future<void> _handleSignUp() async {
    await controller.register();

    final state = controller.state;
    if (!mounted) return;

    if (state is AuthEmailVerificationRequired ||
        state is AuthSuccess) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const IntroPage()),
      );
    }

    if (state is AuthFailure) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text((state as AuthFailure).message),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  // ─── Build ───────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: cs.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(
              horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),

              // 1. الشعار المتحرك
              _buildAnimatedLogo(),
              const SizedBox(height: 20),

              // 2. العناوين
              _buildHeaderTexts(),
              const SizedBox(height: 25),

              // 3. التبويبات
              AuthTabs(
                selectedIndex: 1,
                onChanged: (index) {
                  if (index == 0) _navigateToSignIn();
                },
              ),

              AppSpacing.instance.verticalXL,

              // 4. النموذج
              SignUpForm(controller: controller),

              AppSpacing.instance.verticalXL,

              // 5. زر التسجيل
              PrimaryButton(
                text: controller.isLoading
                    ? 'Creating Account...'
                    : 'Sign Up',
                icon: Icons.arrow_forward_ios_rounded,
                isLoading: controller.isLoading,
                onPressed:
                    controller.isLoading ? null : _handleSignUp,
              ).animate(delay: 700.ms)
               .slideY(
                   begin: 0.4,
                   end: 0,
                   duration: 700.ms,
                   curve: Curves.easeOutBack)
               .fadeIn(duration: 500.ms),

              AppSpacing.instance.verticalXL,

              // 6. التذييل
              AuthFooter(
                text: "Already have an account? ",
                actionText: "Sign In",
                onTap: _navigateToSignIn,
              ).animate(delay: 800.ms).fadeIn(duration: 500.ms),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Animated Logo ───────────────────────────────────────
  Widget _buildAnimatedLogo() {
    final cs       = Theme.of(context).colorScheme;
    final gradient = LinearGradient(
      colors: [cs.primary, cs.secondary],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );

    return Stack(
      alignment: Alignment.center,
      children: [
        // دائرة التوهج الخلفية
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: cs.primary.withValues(alpha: 0.08),
          ),
        )
            .animate()
            .slideY(
                begin: 0.6,
                end: 0,
                duration: const Duration(milliseconds: 850),
                curve: Curves.easeOutBack)
            .rotate(
                begin: -0.6,
                end: 0,
                duration: const Duration(milliseconds: 850),
                curve: Curves.easeOutCubic)
            .fadeIn(duration: const Duration(milliseconds: 600)),

        // أيقونة المستخدم الجديد
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: cs.primary.withValues(alpha: 0.25),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Center(
            child: Icon(
              Icons.person_add,
              size: 38,
              color: cs.onPrimary,
            ),
          ),
        )
            .animate()
            .slideY(
                begin: 0.6,
                end: 0,
                duration: const Duration(milliseconds: 850),
                curve: Curves.easeOutBack)
            .rotate(
                begin: -0.4,
                end: 0,
                duration: const Duration(milliseconds: 850),
                curve: Curves.easeOutCubic)
            .fadeIn(duration: const Duration(milliseconds: 600)),
      ],
    );
  }

  // ─── Header Texts ────────────────────────────────────────
  Widget _buildHeaderTexts() {
    final cs = Theme.of(context).colorScheme;

    return Column(
      children: [
        Text(
          "Create Account",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: cs.onSurface,
            letterSpacing: -0.5,
          ),
        )
            .animate(delay: 200.ms)
            .slideX(
                begin: -0.3,
                end: 0,
                duration: 700.ms,
                curve: Curves.easeOut)
            .fadeIn(duration: 600.ms),
        AppSpacing.instance.verticalSM,
        Text(
          "Sign up to start your journey",
          style: TextStyle(
            fontSize: 14,
            color: cs.onSurfaceVariant,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    )
        .animate(delay: 200.ms)
        .slideX(
            begin: 0.3,
            end: 0,
            duration: 700.ms,
            curve: Curves.easeOut)
        .fadeIn(duration: 600.ms);
  }

}