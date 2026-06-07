import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'auth_services.dart';
import 'auth_results.dart';

class AuthController extends ChangeNotifier {
  final IAuthService _authService;

  AuthController({IAuthService? authService})
      : _authService = authService ?? FirebaseAuthService();

  AuthResult<User?> _state = const AuthInitial<User?>();
  // final IAuthService _authService = FirebaseAuthService();
  IAuthService get authService => _authService;
  AuthResult<User?> get state => _state;

  set state(AuthResult<User?> value) {
    _state = value;
    notifyListeners();
  }

  User? get currentUser => _authService.currentUser;

  Future<AuthResult<User?>> signIn(String email, String password) async {
    _state = const AuthLoading<User?>();
    notifyListeners();

    final result = await _authService.signInWithEmail(email, password);
    _state = result;
    notifyListeners();
    return result;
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

  // set state(AuthResult<User?> newState) {
  //   _state = newState;
  //   notifyListeners();
  // }
}
