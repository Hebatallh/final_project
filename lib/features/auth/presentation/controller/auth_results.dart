import 'package:firebase_auth/firebase_auth.dart';

/// ==========================================================
/// Auth Result (Sealed Class)
/// يمثل حالات المصادقة: تحميل، نجاح، فشل
/// ==========================================================
sealed class AuthResult<T> {
  const AuthResult();
}

/// 🔄 حالة التحميل
class AuthLoading<T> extends AuthResult<T> {
  const AuthLoading();
}

/// ✅ حالة النجاح
class AuthSuccess<T> extends AuthResult<T> {
  final T data;
  const AuthSuccess(this.data);
}

/// ❌ حالة الفشل
class AuthFailure<T> extends AuthResult<T> {
  final String message;
  const AuthFailure(this.message);
}