import 'package:flutter_test/flutter_test.dart';

import 'package:finalproject/features/auth/presentation/controller/auth_validators.dart';

void main() {
  test('AuthValidators validates login fields', () {
    expect(AuthValidators.email('user@example.com'), isNull);
    expect(AuthValidators.email('bad-email'), isNotNull);
    expect(AuthValidators.password('123456'), isNull);
    expect(AuthValidators.password('123'), isNotNull);
  });
}
