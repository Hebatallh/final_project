import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'auth_services.dart';
import 'auth_results.dart';

class AuthController extends ChangeNotifier {
<<<<<<< HEAD
  final IAuthService _authService;

  AuthController({IAuthService? authService})
      : _authService = authService ?? FirebaseAuthService();

  AuthResult<User?> _state = const AuthInitial<User?>();
=======
  final IAuthService _authService = FirebaseAuthService();
  IAuthService get authService => _authService;
  final FirebaseAuth _firebaseAuth =
      FirebaseAuth.instance; // للوصول المباشر للـ reload
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8

  AuthResult<User?> get state => _state;

  set state(AuthResult<User?> value) {
    _state = value;
    notifyListeners();
  }

  User? get currentUser => _authService.currentUser;

  Future<AuthResult<User?>> signIn(String email, String password) async {
    _state = const AuthLoading<User?>();
    notifyListeners();

<<<<<<< HEAD
    final result = await _authService.signInWithEmail(email, password);
    _state = result;
    notifyListeners();
    return result;
=======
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
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
  }

  Future<void> signOut() async {
    await _authService.signOut();
    _state = const AuthUnauthenticated<User?>();
    notifyListeners();
  }

  @override
  void dispose() {
    super.dispose();
  }
<<<<<<< HEAD
=======

  set state(AuthResult<User?> newState) {
    _state = newState;
    notifyListeners();
  }
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
}
