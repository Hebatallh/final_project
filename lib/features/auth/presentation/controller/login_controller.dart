import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'auth_controller.dart';
import 'auth_results.dart';
import 'auth_validators.dart';
import '../../../auth/presentation/controller/auth_services.dart'; // تأكد من المسار الصحيح

class LoginController extends AuthController {
  // Controllers الخاصة بالنموذج
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _isObscured = true;

  bool get isObscured => _isObscured;

  /// تبديل إظهار/إخفاء كلمة المرور
  void togglePassword() {
    _isObscured = !_isObscured;
    notifyListeners();
  }

  /// تسجيل الدخول
  Future<AuthResult<User?>> login(
    String email,
    String password,
  ) async {
    // 1. التحقق المحلي من المدخلات
    final String? emailError = AuthValidators.loginEmail(email);
    final String? passwordError = AuthValidators.loginPassword(password);

    if (emailError != null || passwordError != null) {
      state = AuthFailure<User?>(
        emailError ?? passwordError!,
      );
      notifyListeners();
      return state;
    }

    // 2. استدعاء Firebase عبر AuthController (هذا يستدعي signIn)
    await signIn(
      email.trim(),
      password,
    );

    // 3. إرجاع الحالة النهائية (للواجهة)
    return state;
  }

  /// 🔥 دالة للتحقق مما إذا كان المستخدم مسؤولاً (Admin)
  Future<bool> isAdmin() async {
    // استخدام authService الموروث من AuthController
    return await authService.isAdmin();
  }

  /// هل يحتاج المستخدم لتفعيل البريد الإلكتروني؟
  bool get needsEmailVerification =>
      state is AuthEmailVerificationRequired<User?>;
      
  /// هل تم تسجيل الدخول بنجاح؟
  bool get isLoggedIn => state is AuthSuccess<User?>;

  /// تنظيف الموارد
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}