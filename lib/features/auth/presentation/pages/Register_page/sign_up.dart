// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:material_symbols_icons/material_symbols_icons.dart';
// import '../login_page/login_page.dart';

// class SignUpPage extends StatefulWidget {
//   const SignUpPage({super.key});

//   @override
//   State<SignUpPage> createState() => _SignUpPageState();
// }

// class _SignUpPageState extends State<SignUpPage> {
//   bool obscurePassword = true;
//   bool obscureConfirmPassword = true;

//   // التدرج اللوني الأساسي للشعار والزر مأخوذ من الهوية البصرية
//   final LinearGradient brandGradient = const LinearGradient(
//     colors: [Color(0xFF0091DA), Color(0xFF00E5FF)],
//     begin: Alignment.centerLeft,
//     end: Alignment.centerRight,
//   );

//   // لون الخلفية الهادئ المائل للزرقة الخفيفة ليطابق صفحة الانترو
//   final Color backgroundColor = const Color(0xFFF8FAFC);

//   // العودة لصفحة تسجيل الدخول بالأنيميشن العكسي
// void _navigateToSignIn() {
//     if (Navigator.of(context).canPop()) {
//       Navigator.of(context).pop();
//     } else {
//       // كإجراء احتياطي إذا فتحت الصفحة بشكل مستقل تماماً دون وجود صفحة سابقة في الـ Stack
//       Navigator.of(context).pushReplacement(
//         PageRouteBuilder(
//           pageBuilder: (context, animation, secondaryAnimation) => const SignInPage(),
//           transitionsBuilder: (context, animation, secondaryAnimation, child) {
//             const begin = Offset(1.0, 0.0); // خروج عكسي لليسار
//             const end = Offset.zero;
//             const curve = Curves.easeInOutCubic;

//             var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
//             return SlideTransition(
//               position: animation.drive(tween),
//               child: child,
//             );
//           },
//           transitionDuration: const Duration(milliseconds: 600),
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: backgroundColor,
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         // تدرج لوني للخلفية لمنع حدة الألوان الحارة في الأسفل
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               backgroundColor,
//               backgroundColor.withValues(alpha: 0.7),
//               Colors.white, // ينتهي باللون الأبيض النقي
//             ],
//           ),
//         ),
//         child: SafeArea(
//           child: SingleChildScrollView(
//             physics: const BouncingScrollPhysics(),
//             padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 const SizedBox(height: 10),

//                 // 1. الشعار المركزي بالتأثير النبضي والدخول المركب
//                 _buildAnimatedLogo(),
//                 const SizedBox(height: 20),

//                 // 2. العناوين الترحيبية لإنشاء الحساب
//                 _buildHeaderTexts(),
//                 const SizedBox(height: 25),

//                 _buildToggleTabs(),

//                 const SizedBox(height: 11),

//                 // 3. حقول الإدخال الأربعة (تأثير الشلال صعوداً من الأسفل للأعلى)
//                 _buildInputFields(),
//                 const SizedBox(height: 32),

//                 // 4. زر التسجيل الرئيسي (باللمسة الزجاجية والظل المشع المتناسق)
//                 _buildSubmitButton(),
//                 const SizedBox(height: 35),

//                 // 5. نص تحويل المستخدم السفلي للعودة لشاشة الدخول
//                 _buildSwitchToSignIn(),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // MARK: - بناء الأجزاء البرمجية للواجهة (UI Components)

//   Widget _buildAnimatedLogo() {
//     return Stack(
//       alignment: Alignment.center,
//       children: [
//         // تأثير التوهج المستمر خلف الأيقونة
//         Container(
//           width: 120,
//           height: 120,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: brandGradient.colors.first.withValues(alpha: 0.08),
//           ),
//         )
//             .animate()
//             .slideY(
//               begin: 0.6,
//               end: 0,
//               duration: const Duration(milliseconds: 850),
//               curve: Curves.easeOutBack,
//             )
//             .rotate(
//               begin: -0.6,
//               end: 0,
//               duration: const Duration(milliseconds: 850),
//               curve: Curves.easeOutCubic,
//             )
//             .fadeIn(duration: const Duration(milliseconds: 600)),

//         // الأيقونة المربعة المنحنية الزوايا بتأثير الدوران والصعود المركب
//         Container(
//           width: 80,
//           height: 80,
//           decoration: BoxDecoration(
//             gradient: brandGradient,
//             borderRadius: BorderRadius.circular(22),
//             boxShadow: [
//               BoxShadow(
//                 color: brandGradient.colors.first.withValues(alpha: 0.25),
//                 blurRadius: 24,
//                 offset: const Offset(0, 8),
//               )
//             ],
//           ),
//           child: const Center(
//           child: Icon(
//               Symbols.person_add, // أيقونة إضافة مستخدم جديد
//               size: 38,
//               color: Colors.white,
//             ),
//           ),
//         )
//             .animate()
//             .slideY(
//               begin: 0.6,
//               end: 0,
//               duration: const Duration(milliseconds: 850),
//               curve: Curves.easeOutBack, // تأثير ارتداد فخم عند الاستقرار
//             )
//             .rotate(
//               begin: -0.4,
//               end: 0,
//               duration: const Duration(milliseconds: 850),
//               curve: Curves.easeOutCubic, // دوران خفيف مدمج مع الصعود
//             )
//             .fadeIn(duration: const Duration(milliseconds: 600)),
//       ],
//     );
//   }

//   Widget _buildHeaderTexts() {
//     return Column(
//       children: [
//         const Text(
//           "Create Account",
//           style: TextStyle(
//             fontSize: 28,
//             fontWeight: FontWeight.w900,
//             color: Color(0xFF1A1A1A),
//             letterSpacing: -0.5,
//           ),
//         ).animate(delay: 200.ms) // تتابع ظهور تالي للشعار
//             .slideX(
//               begin: -0.3,
//               end: 0,
//               duration: 700.ms,
//               curve: Curves.easeOut,
//             )
//             .fadeIn(duration: 600.ms),
//         const SizedBox(height: 8),
//         Text(
//           "Sign up to start your journey",
//           style: TextStyle(
//             fontSize: 14,
//             color: Colors.grey.shade600,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ],
//     )
//         .animate(delay: 200.ms) // تتابع ظهور تالي للشعار
//         .slideX(begin: 0.3, end: 0, duration: 700.ms, curve: Curves.easeOut)
//         .fadeIn(duration: 600.ms);
//   }

// Widget _buildToggleTabs() {
//     return Container(
//       height: 52,
//       padding: const EdgeInsets.all(4),
//       decoration: BoxDecoration(
//         color: const Color(0xFFE2E8F0).withValues(alpha: 0.6),
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Row(
//         children: [
//           // Sign In غير نشط وهو مجرد نص عرض صامت لا يستجيب للضغط هنا
//           Expanded(
//             child: Container(
//               alignment: Alignment.center,
//               child: Text(
//                 "Sign In",
//                 style: TextStyle(
//                     color: Colors.grey.shade600,
//                     fontWeight: FontWeight.w700,
//                     fontSize: 14),
//               ),
//             ),
//           ),
//           // Sign Up نشط ومحاط بالخلفية البيضاء الثابتة كمظهر بصري تلقائي
//           Expanded(
//             child: Container(
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withValues(alpha: 0.05),
//                     blurRadius: 4,
//                     offset: const Offset(0, 2),
//                   )
//                 ],
//               ),
//               alignment: Alignment.center,
//               child: const Text(
//                 "Sign Up",
//                 style: TextStyle(
//                     color: Color(0xFF1A1A1A),
//                     fontWeight: FontWeight.w700,
//                     fontSize: 14),
//               ),
//             ),
//           ),
//         ],
//       ),
//     )
//         .animate(delay: 300.ms)
//         .slideY(begin: 0.3, end: 0, duration: 700.ms, curve: Curves.easeOut)
//         .fadeIn(duration: 600.ms);
//   }

//   Widget _buildInputFields() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // 1. حقل اسم المستخدم (Username)
//         const Text(
//           "Username",
//           style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A)),
//         ).animate(delay: 200.ms) // تتابع ظهور تالي للشعار
//             .slideX(
//               begin: -0.3,
//               end: 0,
//               duration: 700.ms,
//               curve: Curves.easeOut,
//             )
//             .fadeIn(duration: 600.ms),
//         const SizedBox(height: 8),
//         _buildTextFieldContainer(
//           child: TextFormField(
//             decoration: const InputDecoration(
//               hintText: "Enter your username",
//               prefixIcon: Icon(Symbols.person, size: 22, color: Color(0xFF64748B)),
//               border: InputBorder.none,
//               contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//               hintStyle: TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
//             ),
//           ),
//         )
//             .animate(delay: 200.ms) // تتابع ظهور تالي للشعار
//             .slideX(
//               begin: -0.3,
//               end: 0,
//               duration: 700.ms,
//               curve: Curves.easeOut,
//             )
//             .fadeIn(duration: 600.ms),
//         const SizedBox(height: 18),

//         // 2. حقل البريد الإلكتروني (Email)
//         const Text(
//           "Email",
//           style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A)),
//         )            .animate(delay: 200.ms) // تتابع ظهور تالي للشعار
//             .slideX(
//               begin: 0.3,
//               end: 0,
//               duration: 700.ms,
//               curve: Curves.easeOut,
//             )
//             .fadeIn(duration: 600.ms),

//         const SizedBox(height: 8),
//         _buildTextFieldContainer(
//           child: TextFormField(
//             decoration: const InputDecoration(
//               hintText: "Enter your email",
//               prefixIcon: Icon(Symbols.mail, size: 22, color: Color(0xFF64748B)),
//               border: InputBorder.none,
//               contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//               hintStyle: TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
//             ),
//           ),
//         )
//             .animate(delay: 200.ms) // تتابع ظهور تالي للشعار
//             .slideX(
//               begin: -0.3,
//               end: 0,
//               duration: 700.ms,
//               curve: Curves.easeOut,
//             )
//             .fadeIn(duration: 600.ms),
//         const SizedBox(height: 18),

//         // 3. حقل كلمة المرور (Password)
//         const Text(
//           "Password",
//           style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A)),
//         ).animate(delay: 200.ms) // تتابع ظهور تالي للشعار
//             .slideX(
//               begin: -0.3,
//               end: 0,
//               duration: 700.ms,
//               curve: Curves.easeOut,
//             )
//             .fadeIn(duration: 600.ms),
//         const SizedBox(height: 8),
//         _buildTextFieldContainer(
//           child: TextFormField(
//             obscureText: obscurePassword,
//             decoration: InputDecoration(
//               hintText: "Create a password",
//               prefixIcon: const Icon(Symbols.lock, size: 22, color: Color(0xFF64748B)),
//               suffixIcon: IconButton(
//                 icon: Icon(obscurePassword ? Symbols.visibility : Symbols.
//                visibility_off, size: 22, color: const Color(0xFF64748B)),
//                 onPressed: () => setState(() => obscurePassword = !obscurePassword),
//               ),
//               border: InputBorder.none,
//               contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//               hintStyle: const TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
//             ),
//           ),
//         )
//             .animate(delay: 200.ms) // تتابع ظهور تالي للشعار
//             .slideX(
//               begin: -0.3,
//               end: 0,
//               duration: 700.ms,
//               curve: Curves.easeOut,
//             )
//             .fadeIn(duration: 600.ms),

//         const SizedBox(height: 18),

//         // 4. حقل تأكيد كلمة المرور (Confirm Password)
//         const Text(
//           "Confirm Password",
//           style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF1A1A1A)),
//         ).animate(delay: 200.ms) // تتابع ظهور تالي للشعار
//             .slideX(
//               begin: 0.3,
//               end: 0,
//               duration: 700.ms,
//               curve: Curves.easeOut,
//             )
//             .fadeIn(duration: 600.ms),
//         const SizedBox(height: 8),
//         _buildTextFieldContainer(
//           child: TextFormField(
//             obscureText: obscureConfirmPassword,
//             decoration: InputDecoration(
//               hintText: "Confirm your password",
//               prefixIcon: const Icon(Symbols.lock, size: 22, color: Color(0xFF64748B)),
//               suffixIcon: IconButton(
//                 icon: Icon(obscureConfirmPassword ? Symbols.visibility : Symbols.visibility_off, size: 22, color: const Color(0xFF64748B)),
//                 onPressed: () => setState(() => obscureConfirmPassword = !obscureConfirmPassword),
//               ),
//               border: InputBorder.none,
//               contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//               hintStyle: const TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
//             ),
//           ),
//         )
//             .animate(delay: 200.ms) // تتابع ظهور تالي للشعار
//             .slideX(
//               begin: 0.3,
//               end: 0,
//               duration: 700.ms,
//               curve: Curves.easeOut,
//             )
//             .fadeIn(duration: 600.ms),
//       ],
//     );
//   }

//   Widget _buildTextFieldContainer({required Widget child}) {
//     return Container(
//       decoration: BoxDecoration(
//         color: const Color(0xFFF1F5F9).withValues(alpha: 0.7),
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: child,
//     );
//   }

//   Widget _buildSubmitButton() {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 180),
//       curve: Curves.easeOut,
//       width: double.infinity,
//       height: 56,
//       // تصميم الزر المتدرج والمشع بناءً على الكود المرفق بالكامل
//       decoration: BoxDecoration(
//         gradient: brandGradient,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(
//           color: Colors.white.withValues(alpha: 0.18),
//           width: 1,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: brandGradient.colors.first.withValues(alpha: 0.30), // وهج مشع وناعم سفلي
//             blurRadius: 24,
//             spreadRadius: 0,
//             offset: const Offset(0, 10), // تأثير الطفو الجمالي
//           ),
//         ],
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(16),
//         child: Stack(
//           children: [
//             // طبقة الإضاءة الزجاجية العلوية (Glass Highlight)
//             Positioned.fill(
//               child: DecoratedBox(
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                     colors: [
//                       Colors.white.withValues(alpha: 0.22),
//                       Colors.transparent,
//                     ],
//                   ),
//                 ),
//               ),
//             ),

//             // لمعة مشعة إضافية ممتدة في الأعلى لتعطي مظهر ثلاثي الأبعاد فخم
//             Positioned(
//               top: -30,
//               left: -20,
//               right: -20,
//               child: Container(
//                 height: 60,
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [
//                       Colors.white.withValues(alpha: 0.15),
//                       Colors.white.withValues(alpha: 0.04),
//                       Colors.transparent,
//  ],
//                   ),
//                 ),
//               ),
//             ),

//             // نصوص محتوى الزر الرئيسي والأيقونة المصاحبة
//             const Center(
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Text(
//                     'Sign Up',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w700,
//                       letterSpacing: 0.4,
//                     ),
//                   ),
//                   SizedBox(width: 8),
//                   Icon(
//                     Icons.arrow_forward_rounded,
//                     color: Colors.white,
//                     size: 20,
//                   ),
//                 ],
//               ),
//             ),

//             // تأثير الـ Ripple التفاعلي عند النقر المطول
//             Positioned.fill(
//               child: Material(
//                 color: Colors.transparent,
//                 child: InkWell(
//                   borderRadius: BorderRadius.circular(16),
//                   splashColor: Colors.white.withValues(alpha: 0.10),
//                   highlightColor: Colors.white.withValues(alpha: 0.05),
//                   onTap: () {
//                     // اكتب الإجراء هنا عند الضغط على زر تسجيل حساب جديد
//                   },
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     )
//         .animate(delay: 700.ms)
//         .slideY(
//           begin: 0.4,
//           end: 0,
//           duration: const Duration(milliseconds: 700),
//           curve: Curves.easeOutBack, // ارتداد لطيف يحاكي حركة زر الانترو السفلي
//         )
//         .fadeIn(duration: 500.ms);
//   }

//   Widget _buildSwitchToSignIn() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Text("Already have an account? ", style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
//         GestureDetector(
//           onTap: _navigateToSignIn,
//           child: const Text(
//             "Sign In",
//             style: TextStyle(color: Color(0xFF0091DA), fontWeight: FontWeight.w700, fontSize: 14),
//           ),
//         ),
//       ],
//     ).animate(delay: 800.ms).fadeIn(duration: 500.ms);
//   }
// }
 import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
<<<<<<< HEAD:lib/features/auth/presentation/pages/Register_page/sign_up.dart
import 'package:finalproject/shared/widgets/buttons/app_button.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_footer.dart';
import '../login_page/login_page.dart';
import '../intro/intro_page.dart';
=======


import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/app_animations.dart';
import 'package:finalproject/core/theme/text_styles.dart';

import 'package:finalproject/shared/widgets/buttons/app_bottom_nav.dart';

import 'package:finalproject/features/auth/presentation/widgets/auth_logo.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_page/auth_tabs.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_footer.dart';
import 'package:finalproject/features/auth/presentation/widgets/register_form.dart';

import 'package:finalproject/features/auth/presentation/controller/register_controller.dart';
import '../email/EmailVerificationPage.dart';



import '../../controller/auth_results.dart';

>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d:lib/features/auth/presentation/pages/Register_page/SignUp.dart

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  late final RegisterController controller;

<<<<<<< HEAD:lib/features/auth/presentation/pages/Register_page/sign_up.dart
  // العودة لصفحة تسجيل الدخول بالأنيميشن العكسي
void _navigateToSignIn() {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else {
      // كإجراء احتياطي إذا فتحت الصفحة بشكل مستقل تماماً دون وجود صفحة سابقة في الـ Stack
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => const SignInPage(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0); // خروج عكسي لليسار
            const end = Offset.zero;
            const curve = Curves.easeInOutCubic;
            
            var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 600),
=======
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

  Future<void> _handleSignUp() async {
    await controller.register();

    final state = controller.state;

    if (!mounted) return;

    // ✅ التعامل مع حالة النجاح أو الحاجة للتحقق
    if (state is AuthEmailVerificationRequired || state is AuthSuccess) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const VerifyEmailPage(),
        ),
      );
    }

    // ✅ التعامل مع حالة الفشل
    if (state is AuthFailure) {
      final failure = state as AuthFailure;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(failure.message),
          backgroundColor: Colors.redAccent,
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d:lib/features/auth/presentation/pages/Register_page/SignUp.dart
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD:lib/features/auth/presentation/pages/Register_page/sign_up.dart
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: cs.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
                
                // 1. الشعار المركزي بالتأثير النبضي والدخول المركب
                _buildAnimatedLogo(),
                const SizedBox(height: 20),
                
                // 2. العناوين الترحيبية لإنشاء الحساب
                _buildHeaderTexts(),
                const SizedBox(height: 25),
=======
    final state = controller.state;
    final isLoading = state is AuthLoading;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.lgValue,
              vertical: AppSpacing.mdValue,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // الشعار
                const AuthLogo(),
                AppSpacing.instance.verticalLG,
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d:lib/features/auth/presentation/pages/Register_page/SignUp.dart

                // العنوان
                AppAnimations.slideInX(
                  begin: 0.3,
                  delay: 150.ms,
                  child: Column(
                    children: [
                      Text(
                        'Create Account',
                        style: AppTextStyles.instance.displayMedium.copyWith(
                          color: AppColors.darkText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Sign up to start your journey',
                        style: AppTextStyles.instance.bodyMedium.copyWith(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),

<<<<<<< HEAD:lib/features/auth/presentation/pages/Register_page/sign_up.dart
                const SizedBox(height: 11),
                
                // 3. حقول الإدخال الأربعة (تأثير الشلال صعوداً من الأسفل للأعلى)
                _buildInputFields(),
                const SizedBox(height: 32),
                
                // 4. زر التسجيل الرئيسي (باللمسة الزجاجية والظل المشع المتناسق)
                _buildSubmitButton(),
                const SizedBox(height: 35),
                
                // 5. نص تحويل المستخدم السفلي للعودة لشاشة الدخول
                AuthFooter(
                  text: "Already have an account? ",
                  actionText: "Sign In",
                  onTap: _navigateToSignIn,
                ).animate(delay: 800.ms).fadeIn(duration: 500.ms),
            ],
=======
                AppSpacing.instance.verticalXL,

                // التبويبات
                AuthTabs(
                  selectedIndex: 1,
                  onChanged: (index) {
                    if (index == 0) {
                      Navigator.of(context).pop();
                    }
                  },
                ),

                AppSpacing.instance.verticalXL,
 // النموذج
                SignUpForm(controller: controller),

                AppSpacing.instance.verticalXL,

                // الزر
                PrimaryButton(
                  text: isLoading ? 'Creating Account...' : 'Sign Up',
                  icon: Icons.arrow_forward_ios_rounded,
                  onPressed: isLoading ? null : _handleSignUp,
                ),

                AppSpacing.instance.verticalXL,

                // التذييل
                AuthFooter(
                  text: "Already have an account? ",
                  actionText: "Sign In",
                  onTap: () => Navigator.of(context).pop(),
                ),
              ],
            ),
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d:lib/features/auth/presentation/pages/Register_page/SignUp.dart
          ),
        ),
      ),
    );
  }
<<<<<<< HEAD:lib/features/auth/presentation/pages/Register_page/sign_up.dart

  // MARK: - بناء الأجزاء البرمجية للواجهة (UI Components)

  Widget _buildAnimatedLogo() {
    final cs = Theme.of(context).colorScheme;
    final gradient = LinearGradient(
      colors: [cs.primary, cs.secondary],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );
    return Stack(
      alignment: Alignment.center,
      children: [
        // تأثير التوهج المستمر خلف الأيقونة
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
              curve: Curves.easeOutBack,
            )
            .rotate(
              begin: -0.6,
              end: 0,
              duration: const Duration(milliseconds: 850),
              curve: Curves.easeOutCubic,
            )
            .fadeIn(duration: const Duration(milliseconds: 600)),
        
        // الأيقونة المربعة المنحنية الزوايا بتأثير الدوران والصعود المركب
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
              )
            ],
          ),
          child: Center(
          child: Icon(
              Symbols.person_add, // أيقونة إضافة مستخدم جديد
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
              curve: Curves.easeOutBack, // تأثير ارتداد فخم عند الاستقرار
            )
            .rotate(
              begin: -0.4,
              end: 0,
              duration: const Duration(milliseconds: 850),
              curve: Curves.easeOutCubic, // دوران خفيف مدمج مع الصعود
            )
            .fadeIn(duration: const Duration(milliseconds: 600)),
      ],
    );
  }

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
        ).animate(delay: 200.ms) // تتابع ظهور تالي للشعار
            .slideX(
              begin: -0.3,
              end: 0,
              duration: 700.ms,
              curve: Curves.easeOut,
            )
            .fadeIn(duration: 600.ms),
        const SizedBox(height: 8),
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
        .animate(delay: 200.ms) // تتابع ظهور تالي للشعار
        .slideX(begin: 0.3, end: 0, duration: 700.ms, curve: Curves.easeOut)
        .fadeIn(duration: 600.ms);
  }


  Widget _buildToggleTabs() {
    final cs = Theme.of(context).colorScheme;
    return Container(
      height: 52,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: cs.outlineVariant.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // Sign In غير نشط وهو مجرد نص عرض صامت لا يستجيب للضغط هنا
          Expanded(
            child: Container(
              alignment: Alignment.center,
              child: Text(
                "Sign In",
                style: TextStyle(
                    color: cs.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                    fontSize: 14),
              ),
            ),
          ),
          // Sign Up نشط ومحاط بالخلفية البيضاء الثابتة كمظهر بصري تلقائي
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: cs.surface,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: cs.shadow.withValues(alpha: 0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  )
                ],
              ),
              alignment: Alignment.center,
              child: Text(
                "Sign Up",
                style: TextStyle(
                    color: cs.onSurface,
                    fontWeight: FontWeight.w700,
                    fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    )
        .animate(delay: 300.ms)
        .slideY(begin: 0.3, end: 0, duration: 700.ms, curve: Curves.easeOut)
        .fadeIn(duration: 600.ms);
  }


  Widget _buildInputFields() {
    final cs = Theme.of(context).colorScheme;
    final iconColor = cs.onSurfaceVariant;
    final hintColor = cs.onSurfaceVariant.withValues(alpha: 0.6);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. حقل اسم المستخدم (Username)
        Text(
          "Username",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: cs.onSurface),
        ).animate(delay: 200.ms)
            .slideX(begin: -0.3, end: 0, duration: 700.ms, curve: Curves.easeOut)
            .fadeIn(duration: 600.ms),
        const SizedBox(height: 8),
        _buildTextFieldContainer(
          child: TextFormField(
            decoration: InputDecoration(
              hintText: "Enter your username",
              prefixIcon: Icon(Symbols.person, size: 22, color: iconColor),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              hintStyle: TextStyle(color: hintColor, fontSize: 14),
            ),
          ),
        )
            .animate(delay: 200.ms)
            .slideX(begin: -0.3, end: 0, duration: 700.ms, curve: Curves.easeOut)
            .fadeIn(duration: 600.ms),
        const SizedBox(height: 18),

        // 2. حقل البريد الإلكتروني (Email)
        Text(
          "Email",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: cs.onSurface),
        ).animate(delay: 200.ms)
            .slideX(begin: 0.3, end: 0, duration: 700.ms, curve: Curves.easeOut)
            .fadeIn(duration: 600.ms),
        const SizedBox(height: 8),
        _buildTextFieldContainer(
          child: TextFormField(
            decoration: InputDecoration(
              hintText: "Enter your email",
              prefixIcon: Icon(Symbols.mail, size: 22, color: iconColor),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              hintStyle: TextStyle(color: hintColor, fontSize: 14),
            ),
          ),
        )
            .animate(delay: 200.ms)
            .slideX(begin: -0.3, end: 0, duration: 700.ms, curve: Curves.easeOut)
            .fadeIn(duration: 600.ms),
        const SizedBox(height: 18),

        // 3. حقل كلمة المرور (Password)
        Text(
          "Password",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: cs.onSurface),
        ).animate(delay: 200.ms)
            .slideX(begin: -0.3, end: 0, duration: 700.ms, curve: Curves.easeOut)
            .fadeIn(duration: 600.ms),
        const SizedBox(height: 8),
        _buildTextFieldContainer(
          child: TextFormField(
            obscureText: obscurePassword,
            decoration: InputDecoration(
              hintText: "Create a password",
              prefixIcon: Icon(Symbols.lock, size: 22, color: iconColor),
              suffixIcon: IconButton(
                icon: Icon(obscurePassword ? Symbols.visibility : Symbols.visibility_off, size: 22, color: iconColor),
                onPressed: () => setState(() => obscurePassword = !obscurePassword),
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              hintStyle: TextStyle(color: hintColor, fontSize: 14),
            ),
          ),
        )
            .animate(delay: 200.ms)
            .slideX(begin: -0.3, end: 0, duration: 700.ms, curve: Curves.easeOut)
            .fadeIn(duration: 600.ms),

        const SizedBox(height: 18),

        // 4. حقل تأكيد كلمة المرور (Confirm Password)
        Text(
          "Confirm Password",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: cs.onSurface),
        ).animate(delay: 200.ms)
            .slideX(begin: 0.3, end: 0, duration: 700.ms, curve: Curves.easeOut)
            .fadeIn(duration: 600.ms),
        const SizedBox(height: 8),
        _buildTextFieldContainer(
          child: TextFormField(
            obscureText: obscureConfirmPassword,
            decoration: InputDecoration(
              hintText: "Confirm your password",
              prefixIcon: Icon(Symbols.lock, size: 22, color: iconColor),
              suffixIcon: IconButton(
                icon: Icon(obscureConfirmPassword ? Symbols.visibility : Symbols.visibility_off, size: 22, color: iconColor),
                onPressed: () => setState(() => obscureConfirmPassword = !obscureConfirmPassword),
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              hintStyle: TextStyle(color: hintColor, fontSize: 14),
            ),
          ),
        )
            .animate(delay: 200.ms)
            .slideX(begin: 0.3, end: 0, duration: 700.ms, curve: Curves.easeOut)
            .fadeIn(duration: 600.ms),
      ],
    );
  }

  Widget _buildTextFieldContainer({required Widget child}) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: cs.surfaceContainerLow.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(14),
      ),
      child: child,
    );
  }

  Widget _buildSubmitButton() {
    return AppButton(
      text: 'Sign Up',
      icon: Icons.arrow_forward_rounded,
      height: 56,
      borderRadius: 16,
      onTap: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const IntroPage()),
        );
      },
    )
        .animate(delay: 700.ms)
        .slideY(begin: 0.4, end: 0, duration: 700.ms, curve: Curves.easeOutBack)
        .fadeIn(duration: 500.ms);
  }

=======
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d:lib/features/auth/presentation/pages/Register_page/SignUp.dart
}