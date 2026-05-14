 import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/shared/widgets/buttons/app_button.dart';
import 'package:finalproject/shared/widgets/buttons/base_page.dart';
import 'package:finalproject/shared/widgets/cards/glass_card.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_page_header.dart'; // استيراد AuthPageHeader

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFEEF5FF),
              Color(0xFFF8FBFF),
              Color(0xFFEFF5FF),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              children: [
                const SizedBox(height: 40),

                /// TITLE
                Text(
                  'Improve Your\nPosture with AI',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 40,
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                    color: const Color(0xFF0B0B0B),
                    letterSpacing: -1.3,
                  ),
                ),

                const SizedBox(height: 16),

                /// SUBTITLE
                Text(
                  'Unlock a healthier,\nmore aligned you\nwith advanced body scanning.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 17,
                    height: 1.5,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF6E7787),
                  ),
                ),

            AppSpacing.instance.verticalLG,

            // صورة مع تأثير نبض خفيف داخل GlassCard
            Expanded(
              child: GlassCard(
                padding: EdgeInsets.zero,
                child: AnimatedBuilder(
                  animation: pulseAnimation,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: pulseAnimation.value,
                      child: child,
                    );
                  },
                  child: ShaderMask(
                    shaderCallback: (bounds) {
                      return LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.white,
                          Colors.white,
                          Colors.transparent,
                        ],
                        stops: const [0.0, 0.78, 1.0],
                      ).createShader(bounds);
                    },
                    blendMode: BlendMode.dstIn,
                    child: Image.asset(
                      'assets/images/body1.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                /// BUTTON
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    height: 76,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF3A8DFF),
                          Color(0xFF5DA6FF),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF5DA6FF).withOpacity(0.4),
                          blurRadius: 28,
                          offset: const Offset(0, 14),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        'Start My Journey',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ),
                  ),
                ),

            AppSpacing.instance.verticalLG,

            AppButton(
              text: 'Start My Journey',
 size: AppButtonSize.large,
              onTap: () {
                // الانتقال للصفحة التالية
              },
            ),

            AppSpacing.instance.verticalLG,
          ],
        ),
      ),
    );
  }
}










// =========================
// =========================