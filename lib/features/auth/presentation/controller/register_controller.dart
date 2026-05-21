// lib/features/auth/presentation/controller/register_controller.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; // ← لاستيراد FirebaseAuthException
import 'package:cloud_firestore/cloud_firestore.dart'; // ← لاستيراد FirebaseException
import 'package:finalproject/core/theme/mixins/loading_guard.dart';
import 'package:finalproject/features/auth/presentation/controller/auth_services.dart';
import 'package:finalproject/features/auth/presentation/controller/services/Firestore_services.dart';

class RegisterController extends ChangeNotifier with LoadingGuard {
  final IAuthService _authService;
  final IFirestoreService _firestoreService;

  RegisterController({
    IAuthService? authService,
    IFirestoreService? firestoreService,
  })  : _authService = authService ?? FirebaseAuthService(),
        _firestoreService = firestoreService ?? FirebaseFirestoreService();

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

  /// Register a new account + store name in Firestore
  /// Returns an error message string if failed, or null on success
Future<String?> register({
    required String name,
    required String email,
    required String password,
    required String confirmPassword, // أضفنا المعامل الجديد هنا 🔥
  }) {
    return runWithLoading(
      whenBusy: null,
      action: () async {
        try {
          // استدعاء الخدمة وتمرير المعاملات الأربعة لها
          // الـ AuthService الآن يتكفل بإنشاء الحساب، فحص الـ Admin التلقائي، وحفظ البيانات في خطوة واحدة
          await _authService.signUpWithEmail(
            name, // يمثل الـ username
            email,
            password,
            confirmPassword,
          );
          
          return null; // نجاح العملية (Success)
        } on FirebaseAuthException catch (e) {
          // هنا يتم فحص الأكواد المخصصة التي أضفتِها في الـ AuthService (مثل password-mismatch أو username-already-exists)
          if (e.code == 'password-mismatch' || e.code == 'username-already-exists') {
            return e.message; // إرجاع الرسالة النصية الواضحة مباشرة للمستخدم
          }
          return _mapAuthError(e.code);
        } on FirebaseException catch (e) {
          return _mapFirestoreError(e.code);
        } catch (e) {
          return 'An unexpected error occurred. Please try again.';
        }
      },
    );
  }

  String _mapAuthError(String code) {
    switch (code) {
      case 'email-already-in-use':
        return 'This email is already in use.';
      case 'invalid-email':
        return 'Invalid email format.';
      case 'weak-password':
        return 'Password is too weak. Use at least 8 characters.';
      default:
        return 'Registration failed. Please try again.';
    }
  }

  String _mapFirestoreError(String code) {
    return 'Failed to save user data. Please try again.';
  }

  @override
  void dispose() {
    super.dispose();
  }
}