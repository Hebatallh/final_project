class AuthValidators {
  const AuthValidators._();

  static String? name(String? value) {
    if ((value ?? '').trim().isEmpty) return 'Name is required';
    return null;
  }

  static String? email(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Email is required';
    if (!email.contains('@')) return 'Enter a valid email';
    return null;
  }

  static String? password(String? value) {
    if ((value ?? '').isEmpty) return 'Password is required';
    if (value!.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  static String? confirmPassword(String? value, String password) {
    final error = AuthValidators.password(value);
    if (error != null) return error;
    if (value != password) return 'Passwords do not match';
    return null;
  }
}
