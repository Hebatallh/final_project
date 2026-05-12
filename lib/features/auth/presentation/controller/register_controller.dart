import 'package:finalproject/features/auth/presentation/controller/auth_controller.dart';

class RegisterController extends AuthController {
  bool _passwordObscured = true;
  bool _confirmPasswordObscured = true;

  bool get passwordObscured => _passwordObscured;
  bool get confirmPasswordObscured => _confirmPasswordObscured;

  void togglePassword() {
    _passwordObscured = !_passwordObscured;
    emit();
  }

  void toggleConfirmPassword() {
    _confirmPasswordObscured = !_confirmPasswordObscured;
    emit();
  }

  Future<bool> register() async {
    return runWithLoading(
      whenBusy: false,
      action: () async {
        await Future.delayed(const Duration(seconds: 2));
        return true;
      },
    );
  }
}
