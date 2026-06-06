// import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'auth_services.dart';
import 'auth_results.dart';
import 'auth_validators.dart';

class RegisterController extends ChangeNotifier {
  final IAuthService _authService;

  RegisterController({IAuthService? authService})
      : _authService = authService ?? FirebaseAuthService();

  // ==========================================================
  // 📊 State
  // ==========================================================

  AuthResult<User?> _state = const AuthInitial();

  AuthResult<User?> get state => _state;

  // ==========================================================
  // 📝 Controllers
  // ==========================================================

  final TextEditingController usernameController =
      TextEditingController();

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  final TextEditingController confirmPasswordController =
      TextEditingController();

  // ==========================================================
  // 👁 Password visibility
  // ==========================================================

  bool _passwordObscured = true;
  bool _confirmPasswordObscured = true;

  bool get passwordObscured => _passwordObscured;
  bool get confirmPasswordObscured =>
      _confirmPasswordObscured;

  void togglePassword() {
    _passwordObscured = !_passwordObscured;
    notifyListeners();
  }

  void toggleConfirmPassword() {
    _confirmPasswordObscured =
        !_confirmPasswordObscured;
    notifyListeners();
  }

  // ==========================================================
  // 🚀 Register
  // ==========================================================

  Future<void> register() async {
    final username = usernameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirmPassword =
        confirmPasswordController.text;

    // Validation
    final usernameError =
        AuthValidators.username(username);
    if (usernameError != null) {
      _state = AuthFailure(usernameError);
      notifyListeners();
      return;
    }

    final emailError = AuthValidators.email(email);
    if (emailError != null) {
      _state = AuthFailure(emailError);
      notifyListeners();
      return;
    }

    final passwordError =
        AuthValidators.password(password);
    if (passwordError != null) {
      _state = AuthFailure(passwordError);
      notifyListeners();
      return;
    }

    if (password != confirmPassword) {
      _state =
          const AuthFailure('Passwords do not match.');
      notifyListeners();
      return;
    }

    // Loading
    _state = const AuthLoading();
    notifyListeners();

    try {
      final result =
          await _authService.signUpWithEmail(
        username,
        email,
        password,
        confirmPassword,
      );

      _state = result;
    } catch (e) {
      _state = AuthFailure(
        'Unexpected error: ${e.toString()}',
      );
    }

    notifyListeners();
  }

  // ==========================================================
  // 🔄 Reset
  // ==========================================================

  void reset() {
    _state = const AuthInitial();
    notifyListeners();
  }

  // ==========================================================
  // 🧹 Dispose
  // ==========================================================

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}