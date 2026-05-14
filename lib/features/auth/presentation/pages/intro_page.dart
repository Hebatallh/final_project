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
    return _IntroView(pulseAnimation: _pulseAnimation);
  }
}

class _IntroView extends BasePage {
  final Animation<double> pulseAnimation;

  const _IntroView({required this.pulseAnimation});

  @override
  String get screenTitle => '';

  @override
  bool get hasAppBar => false;

  @override
  bool get useAnimationBackground => true;
// ========================================
    @override
  double get blurSigmaX => 20; 

  @override
  bool get showRive => false;


  @override
  Widget buildBody(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.instance.lg,
        ),
        child: Column(
          children: [
            // استخدام AuthPageHeader بدلاً من العنوان والنص الفرعي القديمين
            const AuthPageHeader(
              subtitle: 'Improve Your\nPosture with AI',
              logoSize: 80, // شعار أصغر مناسب لصفحة التعريف
            ),
            AppSpacing.instance.verticalMD, // مسافة أصغر قليلاً

            // النص الفرعي الإضافي (الشرح)
            Text(
              'Unlock a healthier,\nmore aligned you\nwith advanced body scanning.',
              textAlign: TextAlign.center,
              style: AppTextStyles.instance.headlineSmall.copyWith(
                height: 1.5,
                fontWeight: FontWeight.w500,
                color: AppColors.mediumGray,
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








