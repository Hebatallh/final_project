import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:finalproject/features/auth/presentation/controller/auth_services.dart';
import 'package:finalproject/features/auth/presentation/controller/auth_results.dart';
import 'package:finalproject/features/auth/presentation/controller/auth_validators.dart';

class AuthController extends ChangeNotifier {
  final IAuthService _authService = FirebaseAuthService();
  IAuthService get authService => _authService;
  final FirebaseAuth _firebaseAuth =
      FirebaseAuth.instance; // للوصول المباشر للـ reload

  AuthResult<User?> _state = const AuthInitial();
  AuthResult<User?> get state => _state;

  User? get currentUser => _authService.currentUser;

  bool get isLoading => _state is AuthLoading;

  /// دالة تسجيل الدخول مع منطق التحقق من الإيميل
  Future<void> signIn(String email, String password) async {
    final String? validationError = _validateInputs(email, password);
    if (validationError != null) {
      _state = AuthFailure(validationError);
      notifyListeners();
      return;
    }

    _state = const AuthLoading();
    notifyListeners();

    try {
      // 1. تنفيذ الخدمة (تسجيل الدخول عبر Firebase)
      final result = await _authService.signInWithEmail(email.trim(), password);

      // 2. إذا نجحت العملية، نتحقق من حالة الإيميل
      if (result is AuthSuccess<User?>) {
        final user = result.data;

        if (user != null) {
          // 🔥 المنطق الجديد: التحديث الإجباري لحالة المستخدم
          await user.reload();
          final refreshedUser = _firebaseAuth.currentUser;

          if (refreshedUser != null && refreshedUser.emailVerified) {
            _state = AuthSuccess(refreshedUser);
          } else {
            // إذا لم يتم التفعيل، نسجل الخروج ونعطي رسالة
            await _firebaseAuth.signOut();
            _state = const AuthEmailVerificationRequired(
              "يرجى تفعيل بريدك الإلكتروني قبل تسجيل الدخول.",
            );
          }
        }
      } else {
        // إذا فشل الـ AuthService (مثلاً خطأ في كلمة المرور)
        _state = result;
      }
    } catch (e) {
      _state = AuthFailure("حدث خطأ غير متوقع: ${e.toString()}");
    } finally {
      notifyListeners();
    }
  }

  String? _validateInputs(String email, String password) {
    final emailError = AuthValidators.loginEmail(email);
    if (emailError != null) return emailError;

    final passwordError = AuthValidators.loginPassword(password);
    if (passwordError != null) return passwordError;

    return null;
  }

  Future<void> signOut() async {
    await _authService.signOut();
    _state = const AuthUnauthenticated();
    notifyListeners();
  }

  void resetState() {
    _state = const AuthInitial();
    notifyListeners();
  }

  set state(AuthResult<User?> newState) {
    _state = newState;
    notifyListeners();
  }
}
