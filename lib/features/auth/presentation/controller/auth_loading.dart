// // import 'package:flutter/material.dart';
// // import 'package:finalproject/features/auth/presentation/controller/auth_services.dart';
// // import 'package:finalproject/features/auth/presentation/controller/auth_results.dart';
// // import 'package:finalproject/features/auth/presentation/pages/login_page/login_page.dart';
// // // import 'package:finalproject/features/auth/presentation/pages/home_page.dart';
// // // import 'package:finalproject/features/auth/presentation/pages/admin_dashboard.dart';
// // import 'package:finalproject/features/auth/presentation/pages/loading_page.dart';
// // import 'package:finalproject/features/auth/presentation/pages/intro/intro_page.dart';
// // import 'package:firebase_auth/firebase_auth.dart';

// // class AuthLoading extends StatefulWidget {
// //   const AuthLoading({super.key});

// //   @override
// //   State<AuthLoading> createState() => _AuthLoadingState();
// // }

// // class _AuthLoadingState extends State<AuthLoading> {
// //   final IAuthService _authService = FirebaseAuthService();
// //   bool _isNavigationExecuted = false;

// //   @override
// //   void initState() {
// //     super.initState();



// //     // 1. التحقق من المستخدم الحالي فورًا
// //     final currentUser = _authService.currentUser;
// //     if (currentUser != null && !_isNavigationExecuted) {
// //       _isNavigationExecuted = true;
// //       _checkAdminAndNavigate(currentUser);
// //       return;
// //     }

// //     // 2. إذا لم يكن هناك مستخدم، نبدأ الاستماع
// //     _authService.authStateChanges.listen((result) {
// //       if (mounted && !_isNavigationExecuted) {
// //         _handleAuthResult(result);
// //       }
// //     });
// //   }

// //   void _handleAuthResult(AuthResult<User?> result) {
// //     if (_isNavigationExecuted) return;
// //     if (result is AuthLoading) return;
// //     if (result is AuthSuccess<User?>) {
// //       _isNavigationExecuted = true;
// //       _checkAdminAndNavigate(result.data);
// //       return;
// //     }
// //     if (result is AuthFailure) {
// //       _isNavigationExecuted = true;
// //       _navigateToLogin();
// //       return;
// //     }
// //   }

// //   Future<void> _checkAdminAndNavigate(User? user) async {
// //     if (user == null) return;
// //     try {
// //       final isAdmin = await _authService.isAdmin();
// //       print('✅ User exists. isAdmin: $isAdmin'); // هذا السطر للتأكد
// //       if (!mounted) return;
// //       if (isAdmin) {
// //         Navigator.pushReplacement(
// //           context,
// //           MaterialPageRoute(builder: (_) => const IntroPage()),
// //         );
// //       } else {
// //         Navigator.pushReplacement(
// //           context,
// //           MaterialPageRoute(builder: (_) => const IntroPage()),
// //         );
// //       }
// //     } catch (e) {
// //       print('❌ Error checking admin: $e');
// //       if (!mounted) return;
// //       Navigator.pushReplacement(
// //         context,
// //         MaterialPageRoute(builder: (_) => const IntroPage()),
// //       );
// //     }
// //   }

// //   void _navigateToLogin() {
// //     Navigator.pushReplacement(
// //       context,
// //       MaterialPageRoute(builder: (_) => const SignInPage()),
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return const LoadingPage();
// //   }
// // }


// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// import 'package:finalproject/features/auth/presentation/pages/login_page/login_page.dart';
// import 'package:finalproject/features/auth/presentation/pages/intro/intro_page.dart';
// import 'package:finalproject/features/auth/presentation/controller/auth_services.dart';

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
//     _checkAuth();
//   }

//   Future<void> _checkAuth() async {
//     await Future.delayed(const Duration(milliseconds: 800)); // splash feel

//     final user = FirebaseAuth.instance.currentUser;

//     if (!mounted) return;

//     // 1️⃣ Not logged in
//     if (user == null) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const SignInPage()),
//       );
//       return;
//     }

//     // 2️⃣ Logged in → check role (future admin support)
//     try {
//       await _authService.isAdmin();

//       if (!mounted) return;

//       // مؤقتًا الاثنين نفس الصفحة
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const IntroPage()),
//       );
//     } catch (e) {
//       // fallback آمن
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const IntroPage()),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return const Scaffold(
//       body: Center(
//         child: CircularProgressIndicator(),
//       ),
//     );
//   }
// }