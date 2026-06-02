// // lib/features/auth/logic/auth_loading.dart

// import 'package:finalproject/features/auth/presentation/pages/intro/intro_page.dart';
// import 'package:flutter/material.dart';
// import 'package:finalproject/features/auth/presentation/controller/auth_services.dart';
// import 'package:finalproject/features/auth/presentation/pages/login_page/login_page.dart';
// // import 'package:finalproject/features/auth/presentation/pages/home_page.dart';
// // import 'package:finalproject/features/auth/presentation/pages/admin_dashboard.dart';
// import 'package:finalproject/features/auth/presentation/pages/loading_page.dart';

// class AuthLoading extends StatefulWidget {
//   const AuthLoading({super.key});

//   @override
//   State<AuthLoading> createState() => _AuthLoadingState();
// }

// class _AuthLoadingState extends State<AuthLoading> {
//   final IAuthService _authService = FirebaseAuthService();

//   @override
//   void initState() {
//     super.initState();
//     _checkAuthState();
//   }

//   Future<void> _checkAuthState() async {
//     final user = _authService.currentUser;
    
//     if (user == null) {
//       // غير مسجل -> صفحة الدخول
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const SignInPage()),
//       );
//       return;
//     }

//     // مسجل -> نتحقق من الأدمن
//     final isAdmin = await _authService.isAdmin();
//     if (isAdmin) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const IntroPage()),
//       );
//     } else {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const IntroPage()),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     // أثناء التحقق، نعرض صفحة التحميل (الواجهة فقط)
//     return const LoadingPage();
//   }
// }