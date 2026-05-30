import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'auth_controller.dart';
import 'auth_results.dart';
import 'auth_validators.dart';

class LoginController extends AuthController {
  bool _isObscured = true;

  bool get isObscured => _isObscured;

  /// تبديل حالة إظهار/إخفاء كلمة المرور
  void togglePassword() {
    _isObscured = !_isObscured;
    notifyListeners();
  }

  /// دالة تسجيل الدخول النهائية:
  /// 1. تتحقق من البيانات محلياً.
  /// 2. إذا فشلت، تحدث الحالة وتخرج.
  /// 3. إذا نجحت، تستدعي الخدمة الأساسية وتحدث الحالة بناءً على النتيجة.
  Future<AuthResult<User?>> login(String email, String password) async {
    
    // 1. التحقق من صحة المدخلات محلياً (Validation)
    final String? emailError = AuthValidators.loginEmail(email);
    final String? passwordError = AuthValidators.loginPassword(password);

    if (emailError != null || passwordError != null) {
      // تعيين الحالة مباشرة بـ AuthFailure
      state = AuthFailure<User?>(emailError ?? passwordError!);
      return state;
    }

    // 2. إذا كانت البيانات صحيحة، نستدعي دالة signIn الموروثة
    // (هذه الدالة داخل AuthController ستقوم بـ notifyListeners تلقائياً)
    await signIn(email, password);

    // 3. إرجاع الحالة النهائية (سواء نجاح أو فشل من Firebase)
    return state;
  }

  /// خاصية مساعدة للواجهة للتحقق من حالة التحقق من البريد
  bool get needsEmailVerification => state is AuthEmailVerificationRequired<User?>;
}