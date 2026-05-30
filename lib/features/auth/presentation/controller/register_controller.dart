// lib/features/auth/presentation/controller/register_controller.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:finalproject/core/theme/mixins/loading_guard.dart';
import 'package:finalproject/features/auth/presentation/controller/auth_services.dart';
import 'package:finalproject/features/auth/presentation/controller/auth_results.dart'; // استيراد الـ Sealed class

class RegisterController extends ChangeNotifier with LoadingGuard {
  final IAuthService _authService;

  // الحالة الحالية
  AuthResult<User?> _state = const AuthInitial();
  AuthResult<User?> get state => _state;

  RegisterController({IAuthService? authService}) 
      : _authService = authService ?? FirebaseAuthService();

  bool _passwordObscured = true;
  bool _confirmPasswordObscured = true;

  bool get passwordObscured => _passwordObscured;
  bool get confirmPasswordObscured => _confirmPasswordObscured;

  void togglePassword() {
    _passwordObscured = !_passwordObscured;
    notifyListeners();
  }

  void toggleConfirmPassword() {
    _confirmPasswordObscured = !_confirmPasswordObscured;
    notifyListeners();
  }

  void resetState() {
    _state = const AuthInitial();
    notifyListeners();
  }

  /// Register a new account
Future<void> register({
  required String name,
  required String email,
  required String password,
  required String confirmPassword,
}) async {
  // 1. التحقق محلياً
  if (password != confirmPassword) {
    _state = const AuthFailure("Passwords do not match.");
    notifyListeners();
    return;
  }

  _state = const AuthLoading();
  notifyListeners();

  try {
    // 2. التواصل مع Firebase مباشرة للحصول على الـ UserCredential (الذي يحتوي على .user)
    final UserCredential credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);

    // 3. هنا نستخدم الكائن الحقيقي من Firebase بأمان
    if (credential.user != null) {
      await credential.user!.sendEmailVerification();
      await FirebaseAuth.instance.signOut();
      
      // 4. تحديث الحالة برسالة نجاح واضحة
      _state = const AuthMessage("Account created! Please check your email to verify.");
    }
  } on FirebaseAuthException catch (e) {
    _state = AuthFailure(_mapAuthError(e.code));
  } catch (e) {
    _state = const AuthFailure('An unexpected error occurred.');
  } finally {
    notifyListeners();
  }
}

  String _mapAuthError(String code) {
    switch (code) {
      case 'email-already-in-use': return 'This email is already in use.';
      case 'invalid-email': return 'Invalid email format.';
      case 'weak-password': return 'Password is too weak.';
      default: return 'Registration failed: $code';
    }
  }
}