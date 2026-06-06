import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'auth_services.dart';
import 'auth_results.dart';

class VerifyEmailController extends ChangeNotifier {
  final IAuthService _authService;

  VerifyEmailController({
    IAuthService? authService,
  }) : _authService = authService ?? FirebaseAuthService();

  AuthResult<User?> _state = const AuthInitial<User?>();

  AuthResult<User?> get state => _state;

  bool _isResending = false;
  bool get isResending => _isResending;

  User? get currentUser => _authService.currentUser;

  /// إرسال رابط التحقق مرة أخرى
  Future<void> resendVerification() async {
    if (_isResending) return;

    _isResending = true;
    notifyListeners();

    try {
      await _authService.sendEmailVerification();
    } catch (e) {
      _state = AuthFailure<User?>(
        e.toString(),
      );
    } finally {
      _isResending = false;
      notifyListeners();
    }
  }

  /// التحقق من حالة البريد بعد الضغط على الرابط
  Future<void> checkVerification() async {
    _state = const AuthLoading<User?>();
    notifyListeners();

    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        _state = const AuthFailure<User?>(
          'User not found.',
        );

        notifyListeners();
        return;
      }

      await user.reload();

      final refreshedUser =
          FirebaseAuth.instance.currentUser;

      if (refreshedUser != null &&
          refreshedUser.emailVerified) {
        _state = AuthSuccess<User?>(
          refreshedUser,
        );
      } else {
        _state = const AuthInfo<User?>(
          'Waiting for email verification...',
        );
      }
    } on FirebaseAuthException catch (e) {
      _state = AuthFailure<User?>(
        e.message ?? 'Authentication error',
      );
    } catch (e) {
      _state = AuthFailure<User?>(
        e.toString(),
      );
    }

    notifyListeners();
  }

  void reset() {
    _state = const AuthInitial<User?>();
    notifyListeners();
  }

  @override
  void dispose() {
    super.dispose();
  }
} 