<<<<<<< HEAD
=======
// import 'package:finalproject/features/auth/presentation/pages/intro/intro_page.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:material_symbols_icons/material_symbols_icons.dart';
// import '../Register_page/SignUp.dart';
// import '../email/EmailVerificationPage.dart';
// // تأكد من إنشاء هذا الملف بجانبه لصفحة التسجيل

// class SignInPage extends StatefulWidget {
//   const SignInPage({super.key});

//   @override
//   State<SignInPage> createState() => _SignInPageState();
// }

// class _SignInPageState extends State<SignInPage> {
//   bool obscurePassword = true;

//   // التدرج اللوني الأساسي للشعار والزر مأخوذ من الهوية البصرية المرفقة
//   final LinearGradient brandGradient = const LinearGradient(
//     colors: [Color(0xFF0091DA), Color(0xFF00E5FF)],
//     begin: Alignment.centerLeft,
//     end: Alignment.centerRight,
//   );

//   // لون الخلفية الهادئ المائل للزرقة الخفيفة ليطابق صفحة الانترو
//   final Color backgroundColor = const Color(0xFFF8FAFC);

//   // دالة الانتقال لصفحة التسجيل بالأنيميشن المخصص
// // دالة الانتقال الاحترافية من صفحة تسجيل الدخول إلى صفحة التسجيل
//   void _navigateToSignUp() {
//     Navigator.of(context).push(
//       PageRouteBuilder(
//         pageBuilder: (context, animation, secondaryAnimation) => const SignUpPage(),
//         transitionsBuilder: (context, animation, secondaryAnimation, child) {
//           // تأثير دفع جانبي ناعم من اليمين إلى اليسار يتوافق مع حركة الدخول
//           const begin = Offset(1.0, 0.0); 
//           const end = Offset.zero;
//           const curve = Curves.easeInOutCubic; // نعومة حركية ممتازة
          
//           var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
//           return SlideTransition(
//             position: animation.drive(tween),
//             child: child,
//           );
//         },
//         transitionDuration: const Duration(milliseconds: 600), // سرعة مناسبة وغير مزعجة للمستخدم
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: backgroundColor,
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         // نفس تركيب التدرج اللوني للخلفية لمنع حدة الألوان الحارة في الأسفل
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               backgroundColor,
//               backgroundColor.withValues(alpha: 0.7),
//               Colors.white, // ينتهي باللون الأبيض النقي تماماً
//             ],
//           ),
//         ),
//         child: SafeArea(
//           child: SingleChildScrollView(
//             physics: const BouncingScrollPhysics(),
//             padding: const EdgeInsets.symmetric(
//               horizontal: 24.0,
//               vertical: 20.0,
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 const SizedBox(height: 25),

//                 // 1. الشعار المركزي بالتأثير النبضي والدخول المركب
//                 _buildAnimatedLogo(),
//                 const SizedBox(height: 35),

//                 // 2. العناوين الترحيبية
//                 _buildHeaderTexts(),

//                 const SizedBox(height: 32),

//                 // 3. التبديل العلوي (Sign In / Sign Up)
//                 _buildToggleTabs(),

//                 const SizedBox(height: 32),

//                 // 4. حقول الإدخال (تأثير الشلال صعوداً من الأسفل للأعلى)
//                 _buildInputFields(),

//                 const SizedBox(height: 16),

//                 // 5. رابط نسيت كلمة المرور
//                 _buildForgotPasswordButton(),

//                 const SizedBox(height: 35),

//                 // 6. زر الدخول الرئيسي (باللمسة الزجاجية والظل المشع المتناسق)
//                 _buildSubmitButton(),

//                 const SizedBox(height: 35),

//                 // 7. الخط الفاصل
//                 _buildDivider(),

//                 const SizedBox(height: 24),

//                 // 8. أزرار التواصل الاجتماعي
//                 _buildSocialButtons(),

//                 const SizedBox(height: 40),

//                 // 9. نص تحويل المستخدم السفلي
//                 _buildSwitchToSignUp(),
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
//               width: 130,
//               height: 130,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: brandGradient.colors.first.withValues(alpha: 0.08),
//               ),
//             )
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
//               width: 85,
//               height: 85,
//               decoration: BoxDecoration(
//                 gradient: brandGradient,
//                 borderRadius: BorderRadius.circular(24),
//                 boxShadow: [
//                   BoxShadow(
//                     color: brandGradient.colors.first.withValues(alpha: 0.25),
//                     blurRadius: 24,
//                     offset: const Offset(0, 8),
//                   ),
//                 ],
//               ),
//               child: const Center(
//                 child: Icon(
//                   Symbols
//                       .plug_connect_rounded, // أيقونة النبض الطبية المطابقة للصورة المرفقة
//                   size: 40,
//                   color: Colors.white,
//                 ),
//               ),
//             )
//             .animate()
//             .slideY(
//               begin: 0.6,
//               end: 0,
//               duration: const Duration(milliseconds: 850),
//               curve: Curves.easeOutBack,
//             )
//             .rotate(
//               begin: -0.3,
//               end: 0,
//               duration: const Duration(milliseconds: 850),
//               curve: Curves.easeOutCubic,
//             )
//             .fadeIn(duration: const Duration(milliseconds: 600)),
//       ],
//     );
//   }

//   Widget _buildHeaderTexts() {
//     return Column(
//       children: [
//         const Text(
//               "Welcome Back",
//               style: TextStyle(
//                 fontSize: 28,
//                 fontWeight: FontWeight.w900,
//                 color: Color(0xFF1A1A1A),
//                 letterSpacing: -0.5,
//               ),
//             )
//             .animate(delay: 200.ms) // تتابع ظهور تالي للشعار
//             .slideX(
//               begin: -0.3,
//               end: 0,
//               duration: 700.ms,
//               curve: Curves.easeOut,
//             )
//             .fadeIn(duration: 600.ms),

//         const SizedBox(height: 8),
//         Text(
//               "Sign in to continue your journey",
//               style: TextStyle(
//                 fontSize: 14,
//                 color: Colors.grey.shade600,
//                 fontWeight: FontWeight.w500,
//               ),
//             )
//             .animate(delay: 200.ms) // تتابع ظهور تالي للشعار
//             .slideX(begin: 0.3, end: 0, duration: 700.ms, curve: Curves.easeOut)
//             .fadeIn(duration: 600.ms),
//       ],
//     );
//     // .animate(delay: 200.ms) // تتابع ظهور تالي للشعار
//     // .slideX(begin: 0.3, end: 0, duration: 700.ms, curve: Curves.easeOut)
//     // .fadeIn(duration: 600.ms);
//   }

//  Widget _buildToggleTabs() {
//     return Container(
//       height: 52,
//       padding: const EdgeInsets.all(4),
//       decoration: BoxDecoration(
//         color: const Color(0xFFE2E8F0).withValues(alpha: 0.6),
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Row(
//         children: [
//           // Sign In نشط ومحاط بالخلفية البيضاء الثابتة كمظهر بصري تلقائي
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
//                 "Sign In",
//                 style: TextStyle(
//                     color: Color(0xFF1A1A1A),
//                     fontWeight: FontWeight.w700,
//                     fontSize: 14),
//               ),
//             ),
//           ),
//           // Sign Up غير نشط وهو مجرد نص عرض صامت لا يستجيب للضغط هنا
//           Expanded(
//             child: Container(
//               alignment: Alignment.center,
//               child: Text(
//                 "Sign Up",
//                 style: TextStyle(
//                     color: Colors.grey.shade600,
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
//         // حقل البريد الإلكتروني مع حركة صاعدة من الأسفل
//         const Text(
//               "Email",
//               style: TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w700,
//                 color: Color(0xFF1A1A1A),
//               ),
//             )
//             .animate(delay: 350.ms) // تتابع ظهور تالي للشعار
//             .slideX(
//               begin: -0.3,
//               end: 0,
//               duration: 700.ms,
//               curve: Curves.easeOut,
//             )
//             .fadeIn(duration: 600.ms),
//         const SizedBox(height: 8),
//         _buildTextFieldContainer(
//               child: TextFormField(
//                 decoration: const InputDecoration(
//                   hintText: "Enter your email",
//                   prefixIcon: Icon(
//                     Symbols.mail,
//                     size: 22,
//                     color: Color(0xFF64748B),
//                   ),
//                   border: InputBorder.none,
//                   contentPadding: EdgeInsets.symmetric(
//                     vertical: 16,
//                     horizontal: 16,
//                   ),
//                   hintStyle: TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
//                 ),
//               ),
//             )
//             .animate(delay: 400.ms) // توقيت منسق لحركة الشلال
//             .slideX(
//               begin: -0.3,
//               end: 0,
//               duration: 700.ms,
//               curve: Curves.easeOut,
//             )
//             .fadeIn(duration: 600.ms),

//         const SizedBox(height: 20),

//         // حقل كلمة المرور مع حركة صاعدة متأخرة قليلاً (تأثير الشلال العصري)
//         const Text(
//               "Password",
//               style: TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w700,
//                 color: Color(0xFF1A1A1A),
//               ),
//             )
//             .animate(delay: 200.ms) // تتابع ظهور تالي للشعار
//             .slideX(begin: 0.3, end: 0, duration: 700.ms, curve: Curves.easeOut)
//             .fadeIn(duration: 600.ms),
//         const SizedBox(height: 8),
//         _buildTextFieldContainer(
//               child: TextFormField(
//                 obscureText: obscurePassword,
//                 decoration: InputDecoration(
//                   hintText: "Enter your password",
//                   prefixIcon: const Icon(
//                     Symbols.lock,
//                     size: 22,
//                     color: Color(0xFF64748B),
//                   ),
//                   suffixIcon: IconButton(
//                     icon: Icon(
//                       obscurePassword
//                           ? Symbols.visibility
//                           : Symbols.visibility_off,
//                       size: 22,
//                       color: const Color(0xFF64748B),
//                     ),
//                     onPressed: () =>
//                         setState(() => obscurePassword = !obscurePassword),
//                   ),
//                   border: InputBorder.none,
//                   contentPadding: const EdgeInsets.symmetric(
//                     vertical: 16,
//                     horizontal: 16,
//                   ),
//                   hintStyle: const TextStyle(
//                     color: Color(0xFF94A3B8),
//                     fontSize: 14,
//                   ),
//                 ),
//               ),
//             )
//             .animate(delay: 500.ms) // يظهر بعد حقل الايميل بـ 100 ملي ثانية
//             .slideX(begin: 0.3, end: 0, duration: 700.ms, curve: Curves.easeOut)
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

//   Widget _buildForgotPasswordButton() {
//     return Align(
//       alignment: Alignment.centerLeft,
//       child: TextButton(
//         onPressed: () {},
//         style: TextButton.styleFrom(
//           padding: EdgeInsets.zero,
//           overlayColor: Colors.transparent,
//           splashFactory: NoSplash.splashFactory,
//         ),
//         child: const Text(
//           "Forgot password?",
//           style: TextStyle(
//             color: Color(0xFF0091DA),
//             fontWeight: FontWeight.w600,
//             fontSize: 13,
//           ),
//         ),
//       ),
//     ).animate(delay: 550.ms).fadeIn(duration: 500.ms);
//   }

//   Widget _buildSubmitButton() {
//     return AnimatedContainer(
//           duration: const Duration(milliseconds: 180),
//           curve: Curves.easeOut,
//           width: double.infinity,
//           height: 56,
//           // تصميم الزر المتدرج والمشع بناءً على الكود المرفق بالكامل
//           decoration: BoxDecoration(
//             gradient: brandGradient,
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(
//               color: Colors.white.withValues(alpha: 0.18),
//               width: 1,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: brandGradient.colors.first.withValues(
//                   alpha: 0.30,
//                 ), // وهج مشع وناعم سفلي
//                 blurRadius: 24,
//                 spreadRadius: 0,
//                 offset: const Offset(0, 10), // تأثير الطفو الجمالي
//               ),
//             ],
//           ),
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(16),
//             child: Stack(
//               children: [
//                 // طبقة الإضاءة الزجاجية العلوية (Glass Highlight)
//                 Positioned.fill(
//                   child: DecoratedBox(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         begin: Alignment.topCenter,
//                         end: Alignment.bottomCenter,
//                         colors: [
//                           Colors.white.withValues(alpha: 0.22),
//                           Colors.transparent,
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),

//                 // لمعة مشعة إضافية ممتدة في الأعلى لتعطي مظهر ثلاثي الأبعاد فخم
//                 Positioned(
//                   top: -30,
//                   left: -20,
//                   right: -20,
//                   child: Container(
//                     height: 60,
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [
//                           Colors.white.withValues(alpha: 0.15),
//                           Colors.white.withValues(alpha: 0.04),
//                           Colors.transparent,
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),

//                 // نصوص محتوى الزر الرئيسي والأيقونة المصاحبة
//                 const Center(
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Text(
//                         'Sign In',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 16,
//                           fontWeight: FontWeight.w700,
//                           letterSpacing: 0.4,
//                         ),
//                       ),
//                       SizedBox(width: 8),
//                       Icon(
//                         Icons.arrow_forward_rounded,
//                         color: Colors.white,
//                         size: 20,
//                       ),
//                     ],
//                   ),
//                 ),

//                 // تأثير الـ Ripple التفاعلي عند النقر المطول
//                 Positioned.fill(
//                   child: Material(
//                     color: Colors.transparent,
//                     child: InkWell(
//                       borderRadius: BorderRadius.circular(16),
//                       splashColor: Colors.white.withValues(alpha: 0.10),
//                       highlightColor: Colors.white.withValues(alpha: 0.05),
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => IntroPage()),
//                         );
//                       },
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         )
//         .animate(delay: 600.ms)
//         .slideY(
//           begin: 0.4,
//           end: 0,
//           duration: const Duration(milliseconds: 700),
//           curve: Curves.easeOutBack, // ارتداد لطيف يحاكي حركة زر الانترو السفلي
//         )
//         .fadeIn(duration: 500.ms);
//   }

//   Widget _buildDivider() {
//     return Row(
//       children: [
//         const Expanded(child: Divider(color: Color(0xFFE2E8F0), thickness: 1)),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Text(
//             "or continue with",
//             style: TextStyle(
//               fontSize: 12,
//               color: Colors.grey.shade500,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ),
//         const Expanded(child: Divider(color: Color(0xFFE2E8F0), thickness: 1)),
//       ],
//     ).animate(delay: 650.ms).fadeIn(duration: 500.ms);
//   }

//   Widget _buildSocialButtons() {
//     return Row(
//           children: [
//             Expanded(
//               child: Container(
//                 height: 52,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(14),
//                   border: Border.all(color: const Color(0xFFE2E8F0)),
//                 ),
//                 child: OutlinedButton(
//                   onPressed: () {},
//                   style: OutlinedButton.styleFrom(side: BorderSide.none),
//                   child: const Icon(
//                     Symbols.google_home_devices_rounded,
//                     color: Color(0xFF1A1A1A),
//                     size: 24,
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Container(
//                 height: 52,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(14),
//                   border: Border.all(color: const Color(0xFFE2E8F0)),
//                 ),
//                 child: OutlinedButton(
//                   onPressed: () {},
//                   style: OutlinedButton.styleFrom(side: BorderSide.none),
//                   child: const Icon(
//                     Symbols.brand_awareness,
//                     color: Color(0xFF1A1A1A),
//                     size: 24,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         )
//         .animate(delay: 700.ms)
//         .slideY(begin: 0.2, end: 0, duration: 600.ms, curve: Curves.easeOut)
//         .fadeIn(duration: 500.ms);
//   }

//   Widget _buildSwitchToSignUp() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Text(
//           "Don't have an account? ",
//           style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
//         ),
//         GestureDetector(
//           onTap: _navigateToSignUp,
//           child: const Text(
//             "Sign Up",
//             style: TextStyle(
//               color: Color(0xFF0091DA),
//               fontWeight: FontWeight.w700,
//               fontSize: 14,
//             ),
//           ),
//         ),
//       ],
//     ).animate(delay: 750.ms).fadeIn(duration: 500.ms);
//   }
// }
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:provider/provider.dart';

import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
<<<<<<< HEAD
import 'package:finalproject/features/auth/presentation/widgets/auth_page.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_page/auth_shell.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_form.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_footer.dart';
import 'package:finalproject/shared/widgets/buttons/app_bottom_nav.dart';
import 'package:finalproject/shared/widgets/buttons/social_login_button.dart';
import 'package:finalproject/features/auth/presentation/pages/intro/intro_page.dart';
import 'package:finalproject/features/auth/presentation/pages/Register_page/sign_up.dart';
=======
import 'package:finalproject/core/theme/app_animations.dart';

import 'package:finalproject/shared/widgets/buttons/app_bottom_nav.dart';
import 'package:finalproject/shared/widgets/buttons/social_login_button.dart';

import 'package:finalproject/features/auth/presentation/widgets/auth_form.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_footer.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_page/auth_page.dart';
import 'package:finalproject/features/auth/presentation/widgets/auth_page/auth_shell.dart';

import 'package:finalproject/features/auth/presentation/pages/Register_page/SignUp.dart';
import 'package:finalproject/features/auth/presentation/pages/intro/intro_page.dart';

import 'package:finalproject/features/auth/presentation/controller/login_controller.dart';
import 'package:finalproject/features/auth/presentation/controller/auth_results.dart';
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d

class SignInPage extends AuthPage {
  const SignInPage({super.key});

  @override
  double get topPadding => 25;

  void _navigateToSignUp(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const SignUpPage(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutCubic;
<<<<<<< HEAD
          var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
=======

          var tween =
              Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d
          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  @override
  Widget buildAuthBody(BuildContext context) {
<<<<<<< HEAD
=======
    final controller = context.watch<LoginController>();

>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d
    return AuthShell(
      title: "Welcome Back",
      subtitle: "Sign in to continue your journey",
      selectedIndex: 0,
      onTabChanged: (index) {
        if (index == 1) {
          _navigateToSignUp(context);
        }
      },
      child: Column(
        children: [
<<<<<<< HEAD
          AuthForm(
            emailController: TextEditingController(),
            passwordController: TextEditingController(),
            onForgotPassword: () {},
          ),
          const SizedBox(height: 35),
          PrimaryButton(
            text: 'Sign In',
            icon: Icons.arrow_forward_rounded,
            isLoading: false,
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const IntroPage()),
              );
            },
          ).animate(delay: 550.ms)
           .slideY(begin: 0.4, end: 0, duration: 700.ms, curve: Curves.easeOutBack)
           .fadeIn(duration: 500.ms),
          const SizedBox(height: 35),
          _buildDivider().animate(delay: 650.ms).fadeIn(duration: 500.ms),
          AppSpacing.instance.verticalLG,
          _buildSocialButtons().animate(delay: 700.ms)
                               .slideY(begin: 0.2, end: 0, duration: 600.ms, curve: Curves.easeOut)
                               .fadeIn(duration: 500.ms),
          const SizedBox(height: 40),
          AuthFooter(
            text: "Don't have an account? ",
            actionText: "Sign Up",
            onTap: () => _navigateToSignUp(context),
          ).animate(delay: 750.ms).fadeIn(duration: 500.ms),
=======
          /// 🔥 FORM (مربوط فعليًا بالـ controller)
          AuthForm(
            emailController: controller.emailController,
            passwordController: controller.passwordController,
            onForgotPassword: () {
              // TODO: reset password
            },
          ),

          AppSpacing.instance.verticalXL,

          /// 🔥 BUTTON
          AppAnimations.buttonAnimation(
            child: PrimaryButton(
              text: controller.isLoading ? 'Signing in...' : 'Sign In',
              icon: Icons.arrow_forward_ios_rounded,
              onPressed: controller.isLoading
                  ? null
                  : () async {
        final result = await controller.login(
          controller.emailController.text.trim(),
          controller.passwordController.text,
        );

        if (!context.mounted) return;

        result.when(
          initial: () {},
          loading: () {},
          success: (user) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const IntroPage(),
              ),
            );
          },
          failure: (message, code) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(message)),
            );
          },
              validating: (message) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(message)),
                );
              },
              unauthenticated: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Not authenticated"),
                  ),
                );
              },
          emailVerificationRequired: (message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(message)),
            );
          },
          
    info: (message) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(message)),
                );
              },
            );
            },
            ),
          ),

          AppSpacing.instance.verticalMD,

          /// 🔥 ERROR UI (اختياري إضافي)
          if (controller.state is AuthFailure)
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                (controller.state as AuthFailure).message,
                style: const TextStyle(color: Colors.red),
              ),
            ),

          AppSpacing.instance.verticalLG,

          /// divider
          Row(
            children: [
              const Expanded(child: Divider(color: AppColors.border)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'or continue with',
                  style: AppTextStyles.instance.bodyMedium,
                ),
              ),
              const Expanded(child: Divider(color: AppColors.border)),
            ],
          ),

          AppSpacing.instance.verticalMD,

          /// social login
          Row(
            children: [
              Expanded(
                child: SocialLoginButton(
                  icon: Symbols.google_home_devices_rounded,
                  onPressed: () {},
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SocialLoginButton(
                  icon: Symbols.brand_awareness,
                  onPressed: () {},
                ),
              ),
            ],
          ),

          AppSpacing.instance.verticalXL,

          /// footer
          AppAnimations.footerAnimation(
            child: AuthFooter(
              text: "Don't have an account? ",
              actionText: "Sign Up",
              onTap: () => _navigateToSignUp(context),
            ),
          ),
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d
        ],
      ),
    );
  }
<<<<<<< HEAD

  Widget _buildDivider() {
    return Row(
      children: [
        const Expanded(child: Divider(color: AppColors.border, thickness: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "or continue with",
            style: AppTextStyles.instance.divider,
          ),
        ),
        const Expanded(child: Divider(color: AppColors.border, thickness: 1)),
      ],
    );
  }

  Widget _buildSocialButtons() {
    return Row(
      children: [
        Expanded(
          child: SocialLoginButton(
            icon: Symbols.google_home_devices_rounded,
            tooltip: 'Google',
            onPressed: () {},
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: SocialLoginButton(
            icon: Symbols.brand_awareness,
            tooltip: 'Apple',
            onPressed: () {},
          ),
        ),
      ],
    );
  }
}
=======
}
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d
