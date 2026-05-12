import 'package:finalproject/features/auth/presentation/controller/auth_controller.dart';

class LoginController extends AuthController {
  bool _isObscured = true;

  bool get isObscured => _isObscured;

  void togglePassword() {
    _isObscured = !_isObscured;
    emit();
  }

  Future<bool> login({required String email, required String password}) async {
    return runWithLoading(
      whenBusy: false,
      action: () async {
        await Future.delayed(const Duration(seconds: 2));
        return email.trim().isNotEmpty && password.isNotEmpty;
      },
    );
  }
}
