<<<<<<< HEAD
import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:finalproject/features/auth/presentation/controller/auth_services.dart';
import 'package:finalproject/features/auth/presentation/controller/auth_results.dart';
import 'package:finalproject/features/auth/presentation/pages/login_page/login_page.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/shared/widgets/navigation/main_shell.dart';
=======
// import 'dart:math' as math;
// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:finalproject/core/theme/app_colors.dart';
// import 'package:finalproject/core/theme/text_styles.dart';
// import 'package:finalproject/core/theme/app_spacing.dart';
// import 'package:finalproject/shared/widgets/pages/base_page.dart';
// import 'package:finalproject/features/auth/presentation/controller/auth_services.dart';
// import 'package:finalproject/features/auth/presentation/controller/auth_results.dart';
// import 'package:finalproject/features/auth/presentation/pages/login_page/login_page.dart';
// // import 'package:finalproject/features/auth/presentation/pages/home_page.dart';
// // import 'package:finalproject/features/auth/presentation/pages/admin_dashboard.dart';
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage>
    with TickerProviderStateMixin {
  late final AnimationController _progressController;
  late final Animation<double> _progressAnimation;
  final IAuthService _authService = FirebaseAuthService();
  bool _isNavigationExecuted = false;
  bool _authResolved = false;
  String? _authDestination;
  late final StreamSubscription<AuthResult<User?>> _authSubscription;

  late final AnimationController _ring1Controller;
  late final AnimationController _ring2Controller;
  late final AnimationController _ring3Controller;
  late final AnimationController _pulseController;
  late final AnimationController _fadeInController;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );
    _progressAnimation = CurvedAnimation(
      parent: _progressController,
      curve: Curves.easeInOut,
    );
    _progressController.forward();

    _ring1Controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 8000),
    )..repeat();

    _ring2Controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5000),
    )..repeat(reverse: false);

    _ring3Controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _fadeInController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();

    _authSubscription = _authService.authStateChanges.listen(
      (result) {
        if (mounted && !_isNavigationExecuted) {
          _handleAuthResult(result);
        }
      },
      onError: (_) {
        if (mounted && !_isNavigationExecuted) {
          _authResolved = true;
          _authDestination = 'login';
          _tryNavigate();
        }
      },
    );

    _progressController.addListener(_tryNavigate);
  }

  @override
  void dispose() {
    _authSubscription.cancel();
    _progressController.dispose();
    _ring1Controller.dispose();
    _ring2Controller.dispose();
    _ring3Controller.dispose();
    _pulseController.dispose();
    _fadeInController.dispose();
    super.dispose();
  }

  void _tryNavigate() {
    if (_isNavigationExecuted) return;
    final progress = _progressController.value;
    final minProgress = 0.7;
    if (_authResolved && progress >= minProgress) {
      _isNavigationExecuted = true;
      if (_authDestination == 'home') {
        _navigateToHome();
      } else {
        _navigateToLogin();
      }
    }
    if (!_authResolved && _progressController.isCompleted) {
      _isNavigationExecuted = true;
      _navigateToLogin();
    }
  }

  void _handleAuthResult(AuthResult<User?> result) {
    if (_isNavigationExecuted) return;
    if (result is AuthLoading<User?>) return;
    if (result is AuthSuccess<User?>) {
      _authResolved = true;
      _authDestination = 'home';
      _tryNavigate();
      return;
    }
    if (result is AuthUnauthenticated<User?> || result is AuthFailure<User?>) {
      _authResolved = true;
      _authDestination = 'login';
      _tryNavigate();
      return;
    }
  }

  void _navigateToHome() {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, _, _) => const MainShell(),
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  void _navigateToLogin() {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, _, _) => const SignInPage(),
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _LoadingView(
      progressAnimation: _progressAnimation,
      ring1Controller: _ring1Controller,
      ring2Controller: _ring2Controller,
      ring3Controller: _ring3Controller,
      pulseController: _pulseController,
      fadeInController: _fadeInController,
    );
  }
}

class _LoadingView extends StatelessWidget {
  final Animation<double> progressAnimation;
  final AnimationController ring1Controller;
  final AnimationController ring2Controller;
  final AnimationController ring3Controller;
  final AnimationController pulseController;
  final AnimationController fadeInController;

  const _LoadingView({
    required this.progressAnimation,
    required this.ring1Controller,
    required this.ring2Controller,
    required this.ring3Controller,
    required this.pulseController,
    required this.fadeInController,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

<<<<<<< HEAD
    return Scaffold(
      backgroundColor: cs.surface,
      body: FadeTransition(
        opacity: CurvedAnimation(parent: fadeInController, curve: Curves.easeOut),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              _SpineOrbWidget(
                ring1: ring1Controller,
                ring2: ring2Controller,
                ring3: ring3Controller,
                pulse: pulseController,
              ),
              const SizedBox(height: 36),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Spine',
                      style: GoogleFonts.urbanist(
                        fontSize: 36,
                        fontWeight: FontWeight.w700,
                        color: cs.onSurface,
                        letterSpacing: -0.5,
                      ),
                    ),
                    TextSpan(
                      text: 'AI',
                      style: GoogleFonts.urbanist(
                        fontSize: 36,
                        fontWeight: FontWeight.w700,
                        color: cs.primary,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'INTELLIGENT SPINE HEALTH',
                style: GoogleFonts.urbanist(
                  fontSize: 13,
                  color: cs.onSurface,
                  letterSpacing: 1.8,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(flex: 3),
              _AnimatedProgressSection(progressAnimation: progressAnimation),
              const SizedBox(height: 16),
              Text('Please wait...',
                  style: GoogleFonts.urbanist(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: cs.onSurface,
                  )),
              const SizedBox(height: 8),
              Text('v 0.9 BETA',
                  style: GoogleFonts.urbanist(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: cs.onSurface.withValues(alpha: 0.6),
                  )),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
=======
//             // ─── حلقات دوارة + أيقونة Spine ───
//             _SpineOrbWidget(
//               ring1: ring1Controller,
//               ring2: ring2Controller,
//               ring3: ring3Controller,
//               pulse: pulseController,
//             ),

//             const SizedBox(height: 36),

//             // ─── اسم التطبيق ───
//             RichText(
//               textAlign: TextAlign.center,
//               text: const TextSpan(
//                 children: [
//                   TextSpan(
//                     text: 'Spine',
//                     style: TextStyle(
//                       fontFamily: 'Sora',
//                       fontSize: 32,
//                       fontWeight: FontWeight.w800,
//                       color: Colors.white,
//                       letterSpacing: -1,
//                     ),
//                   ),
//                   TextSpan(
//                     text: 'AI',
//                     style: TextStyle(
//                       fontFamily: 'Sora',
//                       fontSize: 32,
//                       fontWeight: FontWeight.w800,
//                       color: Color(0xFF38BDF8), // cyan
//                       letterSpacing: -1,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 6),

//             // ─── tagline ───
//             const Text(
//               'INTELLIGENT SPINE HEALTH',
//               style: TextStyle(
//                 fontSize: 10,
//                 color: Color(0x66FFFFFF),
//                 letterSpacing: 2.5,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),

//             const Spacer(flex: 3),

//             // ─── Progress bar + نسبة مئوية ───
//             _AnimatedProgressSection(progressAnimation: progressAnimation),

//             const SizedBox(height: 16),

//             // ─── النص السفلي: "Please wait..." ───
//             Text(
//               'Please wait...',
//               style: AppTextStyles.instance.bodySmall,
//             ),

//             const SizedBox(height: 8),

//             // ─── الإصدار ───
//             Text(
//               'v 0.9 BETA',
//               style: AppTextStyles.instance.headlineMedium,
//             ),

//             const Spacer(),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ==============================================================
// // 🔮 Widget: دوائر دوارة + أيقونة الـ Spine في المنتصف
// // ==============================================================
// class _SpineOrbWidget extends StatelessWidget {
//   final AnimationController ring1;
//   final AnimationController ring2;
//   final AnimationController ring3;
//   final AnimationController pulse;

//   const _SpineOrbWidget({
//     required this.ring1,
//     required this.ring2,
//     required this.ring3,
//     required this.pulse,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: 180,
//       height: 180,
//       child: Stack(
//         alignment: Alignment.center,
//         children: [
//           // ─── الحلقة الخارجية (بطيئة، عكسية) ───
//           AnimatedBuilder(
//             animation: ring1,
//             builder: (_, __) => Transform.rotate(
//               angle: ring1.value * 2 * math.pi,
//               child: _Ring(
//                 size: 180,
//                 color: const Color(0xFF38BDF8).withOpacity(0.18),
//                 dotColor: const Color(0xFF38BDF8),
//               ),
//             ),
//           ),

//           // ─── الحلقة الوسطى (عكس الاتجاه) ───
//           AnimatedBuilder(
//             animation: ring2,
//             builder: (_, __) => Transform.rotate(
//               angle: -ring2.value * 2 * math.pi,
//               child: _Ring(
//                 size: 140,
//                 color: const Color(0xFF7C3AED).withOpacity(0.28),
//                 dotColor: const Color(0xFF7C3AED),
//               ),
//             ),
//           ),

//           // ─── الحلقة الداخلية (سريعة) ───
//           AnimatedBuilder(
//             animation: ring3,
//             builder: (_, __) => Transform.rotate(
//               angle: ring3.value * 2 * math.pi,
//               child: _Ring(
//                 size: 104,
//                 color: const Color(0xFF38BDF8).withOpacity(0.35),
//                 dotColor: const Color(0xFF38BDF8),
//                 dotSize: 6,
//               ),
//             ),
//           ),

//           // ─── الكرة المركزية مع الـ pulse ───
//           AnimatedBuilder(
//             animation: pulse,
//             builder: (_, child) {
//               final scale = 1.0 + (pulse.value * 0.06);
//               final glowOpacity = 0.25 + (pulse.value * 0.25);
//               return Transform.scale(
//                 scale: scale,
//                 child: Container(
//                   width: 72,
//                   height: 72,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     gradient: const LinearGradient(
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                       colors: [Color(0xFF38BDF8), Color(0xFF7C3AED)],
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: const Color(0xFF38BDF8).withOpacity(glowOpacity),
//                         blurRadius: 28,
//                         spreadRadius: 4,
//                       ),
//                       BoxShadow(
//                         color: const Color(0xFF7C3AED).withOpacity(glowOpacity * 0.6),
//                         blurRadius: 16,
//                         spreadRadius: 2,
//                       ),
//                     ],
//                   ),
//                   child: child,
//                 ),
//               );
//             },
//             child: const Center(child: _SpineIconWidget()),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─── حلقة واحدة مع نقطة مضيئة ───
// class _Ring extends StatelessWidget {
//   final double size;
//   final Color color;
//   final Color dotColor;
//   final double dotSize;

//   const _Ring({
//     required this.size,
//     required this.color,
//     required this.dotColor,
//     this.dotSize = 7,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: size,
//       height: size,
//       child: Stack(
//         alignment: Alignment.center,
//         children: [
//           Container(
//             width: size,
//             height: size,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               border: Border.all(color: color, width: 1.5),
//             ),
//           ),
//           // النقطة المضيئة في أعلى الحلقة
//           Positioned(
//             top: 0,
//             child: Container(
//               width: dotSize,
//               height: dotSize,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: dotColor,
//                 boxShadow: [
//                   BoxShadow(
//                     color: dotColor.withOpacity(0.8),
//                     blurRadius: 8,
//                     spreadRadius: 1,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─── أيقونة الـ Spine (فقرات العمود الفقري) ───
// class _SpineIconWidget extends StatelessWidget {
//   const _SpineIconWidget();

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         _vertebra(width: 22),
//         _disc(),
//         _vertebra(width: 20),
//         _disc(),
//         _vertebra(width: 22),
//         _disc(),
//         _vertebra(width: 20),
//       ],
//     );
//   }

//   Widget _vertebra({required double width}) => Container(
//         width: width,
//         height: 5,
//         margin: const EdgeInsets.symmetric(vertical: 0.5),
//         decoration: BoxDecoration(
//           color: Colors.white.withOpacity(0.95),
//           borderRadius: BorderRadius.circular(2),
//         ),
//       );

//   Widget _disc() => Container(
//         width: 14,
//         height: 2.5,
//         margin: const EdgeInsets.symmetric(vertical: 0.5),
//         decoration: BoxDecoration(
//           color: Colors.white.withOpacity(0.4),
//           borderRadius: BorderRadius.circular(1.5),
//         ),
//       );
// }

// // ==============================================================
// // 📊 Widget: Progress Bar + نسبة مئوية متحركة
// // ==============================================================
// class _AnimatedProgressSection extends StatelessWidget {
//   final Animation<double> progressAnimation;

//   const _AnimatedProgressSection({required this.progressAnimation});

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: progressAnimation,
//       builder: (context, _) {
//         final percent = (progressAnimation.value * 100).toInt();
//         return Column(
//           children: [
//             // ─── النسبة المئوية ───
//             Text(
//               '$percent%',
//               style: const TextStyle(
//                 fontFamily: 'Sora',
//                 fontSize: 14,
//                 fontWeight: FontWeight.w700,
//                 color: Color(0xFF38BDF8),
//                 letterSpacing: 0.5,
//               ),
//             ),
//             const SizedBox(height: 10),

//             // ─── شريط التقدم ───
//             ClipRRect(
//               borderRadius: BorderRadius.circular(10),
//               child: Container(
//                 width: double.infinity,
//                 height: 4,
//                 color: AppColors.legacySecondary,
//                 child: FractionallySizedBox(
//                   alignment: Alignment.centerLeft,
//                   widthFactor: progressAnimation.value,
//                   child: Container(
//                     decoration: const BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [Color(0xFF38BDF8), Color(0xFF7C3AED)],
//                       ),
//                       borderRadius: BorderRadius.all(Radius.circular(10)),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d

class _SpineOrbWidget extends StatelessWidget {
  final AnimationController ring1;
  final AnimationController ring2;
  final AnimationController ring3;
  final AnimationController pulse;

<<<<<<< HEAD
=======
// lib/features/auth/presentation/pages/loading_page.dart

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/app_animations.dart';
import 'package:finalproject/shared/widgets/pages/base_page.dart';

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> with TickerProviderStateMixin {
  late final AnimationController _progressController;
  late final Animation<double> _progressAnimation;
  late final AnimationController _ring1Controller;
  late final AnimationController _ring2Controller;
  late final AnimationController _ring3Controller;
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );
    _progressAnimation = CurvedAnimation(
      parent: _progressController,
      curve: Curves.easeInOut,
    );
    _progressController.forward();

    _ring1Controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 8000),
    )..repeat();
    _ring2Controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5000),
    )..repeat();
    _ring3Controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _progressController.dispose();
    _ring1Controller.dispose();
    _ring2Controller.dispose();
    _ring3Controller.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _LoadingView(
      progressAnimation: _progressAnimation,
      ring1Controller: _ring1Controller,
      ring2Controller: _ring2Controller,
      ring3Controller: _ring3Controller,
      pulseController: _pulseController,
    );
  }
}

class _LoadingView extends BasePage {
  final Animation<double> progressAnimation;
  final AnimationController ring1Controller;
  final AnimationController ring2Controller;
  final AnimationController ring3Controller;
  final AnimationController pulseController;

  const _LoadingView({
    required this.progressAnimation,
    required this.ring1Controller,
    required this.ring2Controller,
    required this.ring3Controller,
    required this.pulseController,
  });

  @override
  bool get isLoader => true;

  @override
  Widget buildBody(BuildContext context) {
    return AppAnimations.fadeIn(
      delay: 0.ms,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(flex: 2),
            _SpineOrbWidget(
              ring1: ring1Controller,
              ring2: ring2Controller,
              ring3: ring3Controller,
              pulse: pulseController,
            ),
            const SizedBox(height: 36),
            RichText(
              textAlign: TextAlign.center,
              text: const TextSpan(
                children: [
                  TextSpan(
                    text: 'Spine',
                    style: TextStyle(
                      fontFamily: 'Sora',
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: -1,
                    ),
                  ),
                  TextSpan(
                    text: 'AI',
                    style: TextStyle(
 fontFamily: 'Sora',
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                      letterSpacing: -1,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'INTELLIGENT SPINE HEALTH',
              style: AppTextStyles.instance.labelLarge.copyWith(
                fontSize: 10,
                color: Colors.black.withOpacity(0.4),
                letterSpacing: 2.5,
              ),
            ),
            const Spacer(flex: 3),
            _AnimatedProgressSection(progressAnimation: progressAnimation),
            const SizedBox(height: 16),
            Text(
              'Please wait...',
              style: AppTextStyles.instance.bodySmall.copyWith(
                color: Colors.black.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'v 0.9 BETA',
              style: AppTextStyles.instance.headlineMedium.copyWith(
                color: Colors.white.withOpacity(0.5),
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}

// ─── دوائر دوارة + أيقونة العمود الفقري ───
class _SpineOrbWidget extends StatelessWidget {
  final AnimationController ring1;
  final AnimationController ring2;
  final AnimationController ring3;
  final AnimationController pulse;

>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d
  const _SpineOrbWidget({
    required this.ring1,
    required this.ring2,
    required this.ring3,
    required this.pulse,
  });
<<<<<<< HEAD
=======

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      height: 180,
      child: Stack(
        alignment: Alignment.center,
        children: [
          _buildRing(ring1, 180, AppColors.primary.withOpacity(0.18), AppColors.primary),
          _buildRing(ring2, 140, AppColors.legacyPrimary.withOpacity(0.28), AppColors.legacyPrimary),
          _buildRing(ring3, 104, AppColors.primary.withOpacity(0.35), AppColors.primary, 6),
          AnimatedBuilder(
            animation: pulse,
            builder: (_, child) {
              final scale = 1.0 + (pulse.value * 0.06);
              final glowOpacity = 0.25 + (pulse.value * 0.25);
              return Transform.scale(
                scale: scale,
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppColors.primary, AppColors.legacyPrimary],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(glowOpacity),
                        blurRadius: 28,
                        spreadRadius: 4,
                      ),
                      BoxShadow(
                        color: AppColors.legacyPrimary.withOpacity(glowOpacity * 0.6),
                        blurRadius: 16,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: child,
                ),
              );
            },
            child: const Center(child: _SpineIconWidget()),
          ),
        ],
      ),
    );
  }

  Widget _buildRing(AnimationController controller, double size, Color color, Color dotColor, [double dotSize = 7]) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) => Transform.rotate(
        angle: controller.value * 2 * math.pi,
        child: SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: size,
                height: size,
 decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: color, width: 1.5),
                ),
              ),
              Positioned(
                top: 0,
                child: Container(
                  width: dotSize,
                  height: dotSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: dotColor,
                    boxShadow: [
                      BoxShadow(
                        color: dotColor.withOpacity(0.8),
                        blurRadius: 8,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── أيقونة العمود الفقري (فقرات) ───
class _SpineIconWidget extends StatelessWidget {
  const _SpineIconWidget();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _vertebra(22),
        _disc(),
        _vertebra(20),
        _disc(),
        _vertebra(22),
        _disc(),
        _vertebra(20),
      ],
    );
  }

  Widget _vertebra(double width) => Container(
        width: width,
        height: 5,
        margin: const EdgeInsets.symmetric(vertical: 0.5),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          borderRadius: BorderRadius.circular(2),
        ),
      );

  Widget _disc() => Container(
        width: 14,
        height: 2.5,
        margin: const EdgeInsets.symmetric(vertical: 0.5),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.4),
          borderRadius: BorderRadius.circular(1.5),
        ),
      );
}

// ─── شريط التقدم + النسبة المئوية ───
class _AnimatedProgressSection extends StatelessWidget {
  final Animation<double> progressAnimation;

  const _AnimatedProgressSection({required this.progressAnimation});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: progressAnimation,
      builder: (context, _) {
        final percent = (progressAnimation.value * 100).toInt();
        return Column(
          children: [
            Text(
              '$percent%',
              style: AppTextStyles.instance.displaySmall.copyWith(
                fontFamily: 'Sora',
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: double.infinity,
                height: 4,
                color: AppColors.border.withOpacity(0.3),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: progressAnimation.value,
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppColors.primary, AppColors.legacyPrimary],
                      ),
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}


>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      height: 180,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: ring1,
builder: (_, _) => Transform.rotate(
               angle: ring1.value * 2 * math.pi,
               child: _Ring(
                 size: 180,
                 color: AppColors.loadingGlowBlue.withValues(alpha: 0.18),
                 dotColor: AppColors.loadingGlowBlue,
               ),
             ),
           ),
           AnimatedBuilder(
             animation: ring2,
             builder: (_, _) => Transform.rotate(
               angle: -ring2.value * 2 * math.pi,
               child: _Ring(
                 size: 140,
                 color: AppColors.loadingGlowPurple.withValues(alpha: 0.28),
                 dotColor: AppColors.loadingGlowPurple,
               ),
             ),
           ),
           AnimatedBuilder(
             animation: ring3,
             builder: (_, _) => Transform.rotate(
               angle: ring3.value * 2 * math.pi,
               child: _Ring(
                 size: 104,
                 color: AppColors.loadingGlowBlue.withValues(alpha: 0.35),
                 dotColor: AppColors.loadingGlowBlue,
                 dotSize: 6,
               ),
            ),
          ),
          AnimatedBuilder(
            animation: pulse,
            builder: (_, child) {
              final scale = 1.0 + (pulse.value * 0.06);
              final glowOpacity = 0.25 + (pulse.value * 0.25);
              return Transform.scale(
                scale: scale,
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppColors.loadingGlowBlue, AppColors.loadingGlowPurple],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.loadingGlowBlue
                            .withValues(alpha: glowOpacity),
                        blurRadius: 28,
                        spreadRadius: 4,
                      ),
                      BoxShadow(
                        color: AppColors.loadingGlowPurple
                            .withValues(alpha: glowOpacity * 0.6),
                        blurRadius: 16,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: child,
                ),
              );
            },
            child: const Center(child: _SpineIconWidget()),
          ),
        ],
      ),
    );
  }
}

class _Ring extends StatelessWidget {
  final double size;
  final Color color;
  final Color dotColor;
  final double dotSize;

  const _Ring({
    required this.size,
    required this.color,
    required this.dotColor,
    this.dotSize = 7,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: color, width: 1.5),
            ),
          ),
          Positioned(
            top: 0,
            child: Container(
              width: dotSize,
              height: dotSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: dotColor,
                boxShadow: [
                  BoxShadow(
                    color: dotColor.withValues(alpha: 0.6),
                    blurRadius: 8,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SpineIconWidget extends StatelessWidget {
  const _SpineIconWidget();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final width = 18.0 - (i * 1.6);
        return Container(
          width: width,
          height: 4,
          margin: const EdgeInsets.symmetric(vertical: 1),
          decoration: BoxDecoration(
            color: cs.onSurface.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(2),
          ),
        );
      }),
    );
  }
}

class _AnimatedProgressSection extends StatelessWidget {
  final Animation<double> progressAnimation;

  const _AnimatedProgressSection({required this.progressAnimation});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return AnimatedBuilder(
      animation: progressAnimation,
      builder: (_, _) {
        return Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: double.infinity,
                height: 4,
                color: cs.onSurface.withValues(alpha: 0.15),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: progressAnimation.value,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppColors.loadingGlowBlue, AppColors.loadingGlowPurple],
                      ),
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${(progressAnimation.value * 100).toInt()}%',
              style: TextStyle(
                color: cs.onSurface.withValues(alpha: 0.67),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        );
      },
    );
  }
}
