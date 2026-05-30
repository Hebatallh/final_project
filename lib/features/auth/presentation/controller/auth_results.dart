import 'package:firebase_auth/firebase_auth.dart';

/// ==========================================================
/// Auth Result (Sealed Class)
/// يمثل حالات المصادقة: تحميل، نجاح، فشل، والتحقق
/// ==========================================================
sealed class AuthResult<T> {
  const AuthResult();
}

/// 🔄 حالة أولية (قبل أي عملية)
class AuthInitial<T> extends AuthResult<T> {
  const AuthInitial();
}

/// 🔄 حالة التحقق من صحة البيانات (قبل إرسال الطلب)
class AuthValidating<T> extends AuthResult<T> {
  final String message;
  const AuthValidating(this.message);
}

/// 🔄 حالة التحميل (أثناء العملية غير المتزامنة)
class AuthLoading<T> extends AuthResult<T> {
  const AuthLoading();
}

/// ✅ حالة النجاح (تحتوي على البيانات)
class AuthSuccess<T> extends AuthResult<T> {
  final T data;
  const AuthSuccess(this.data);
}

/// ❌ حالة الفشل (تحتوي على رسالة الخطأ وكود الخطأ)
class AuthFailure<T> extends AuthResult<T> {
  final String message;
  final String? code; // ⚡️ إضافة كود الخطأ للتعامل البرمجي
  const AuthFailure(this.message, {this.code});
}
class AuthUnauthenticated<T> extends AuthResult<T> {
  const AuthUnauthenticated();
}

class AuthEmailVerificationRequired<T> extends AuthResult<T> {
  final String message;

  const AuthEmailVerificationRequired(this.message);
}

class AuthMessage<T> extends AuthResult<T> {
  final String message;
  const AuthMessage(this.message);
}