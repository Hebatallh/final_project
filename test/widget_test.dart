// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:finalproject/features/auth/presentation/controller/auth_validators.dart';
import 'package:finalproject/features/auth/presentation/controller/login_controller.dart';
import 'package:finalproject/features/auth/presentation/controller/register_controller.dart';

void main() {
  test('LoginController toggles password visibility', () {
    final controller = LoginController();

    expect(controller.isObscured, isTrue);

    controller.togglePassword();

    expect(controller.isObscured, isFalse);
    controller.dispose();
  });

  test('AuthValidators validates login fields', () {
    expect(AuthValidators.email('user@example.com'), isNull);
    expect(AuthValidators.email('bad-email'), isNotNull);
    expect(AuthValidators.password('123456'), isNull);
    expect(AuthValidators.password('123'), isNotNull);
  });

  test('RegisterController toggles both password fields', () {
    final controller = RegisterController();

    controller.togglePassword();
    controller.toggleConfirmPassword();

    expect(controller.passwordObscured, isFalse);
    expect(controller.confirmPasswordObscured, isFalse);
    controller.dispose();
  });
}
