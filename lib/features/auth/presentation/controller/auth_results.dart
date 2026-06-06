<<<<<<< HEAD
/// ==========================================================
/// Auth Result (Sealed Class)
/// يمثل حالات المصادقة: تحميل، نجاح، فشل، والتحقق
/// ==========================================================
=======
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d
sealed class AuthResult<T> {
  const AuthResult();

  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function(T data) success,
    required R Function(String message, String? code) failure,
    required R Function(String message) validating,
    required R Function() unauthenticated,
    required R Function(String message) emailVerificationRequired,
    required R Function(String message) info,
  });
}

/// 🔄 Initial state
class AuthInitial<T> extends AuthResult<T> {
  const AuthInitial();

  @override
  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function(T data) success,
    required R Function(String message, String? code) failure,
    required R Function(String message) validating,
    required R Function() unauthenticated,
    required R Function(String message) emailVerificationRequired,
    required R Function(String message) info,
  }) {
    return initial();
  }
}

/// 🔄 Loading state
class AuthLoading<T> extends AuthResult<T> {
  const AuthLoading();

  @override
  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function(T data) success,
    required R Function(String message, String? code) failure,
    required R Function(String message) validating,
    required R Function() unauthenticated,
    required R Function(String message) emailVerificationRequired,
    required R Function(String message) info,
  }) {
    return loading();
  }
}

/// 🔄 Validating state
class AuthValidating<T> extends AuthResult<T> {
  final String message;

  const AuthValidating(this.message);

  @override
  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function(T data) success,
    required R Function(String message, String? code) failure,
    required R Function(String message) validating,
    required R Function() unauthenticated,
    required R Function(String message) emailVerificationRequired,
    required R Function(String message) info,
  }) {
    return validating(message);
  }
}

/// ✅ Success state
class AuthSuccess<T> extends AuthResult<T> {
  final T data;

  const AuthSuccess(this.data);

  @override
  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function(T data) success,
    required R Function(String message, String? code) failure,
    required R Function(String message) validating,
    required R Function() unauthenticated,
    required R Function(String message) emailVerificationRequired,
    required R Function(String message) info,
  }) {
    return success(data);
  }
}

/// ❌ Failure state
class AuthFailure<T> extends AuthResult<T> {
  final String message;
  final String? code;

  const AuthFailure(this.message, {this.code});

  @override
  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function(T data) success,
    required R Function(String message, String? code) failure,
    required R Function(String message) validating,
    required R Function() unauthenticated,
    required R Function(String message) emailVerificationRequired,
    required R Function(String message) info,
  }) {
    return failure(message, code);
  }
}

/// 🚫 Unauthenticated state
class AuthUnauthenticated<T> extends AuthResult<T> {
  const AuthUnauthenticated();

  @override
  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function(T data) success,
    required R Function(String message, String? code) failure,
    required R Function(String message) validating,
    required R Function() unauthenticated,
    required R Function(String message) emailVerificationRequired,
    required R Function(String message) info,
  }) {
    return unauthenticated();
  }
}

/// 📧 Email verification required
class AuthEmailVerificationRequired<T> extends AuthResult<T> {
  final T? data;
  final String message;

  const AuthEmailVerificationRequired(
    this.message, {
    this.data,
  });

  @override
  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function(T data) success,
    required R Function(String message, String? code) failure,
    required R Function(String message) validating,
    required R Function() unauthenticated,
    required R Function(String message) emailVerificationRequired,
    required R Function(String message) info,
  }) {
    return emailVerificationRequired(message);
  }
}

/// 💬 Generic info message state
class AuthInfo<T> extends AuthResult<T> {
  final String message;

  const AuthInfo(this.message);

  @override
  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function(T data) success,
    required R Function(String message, String? code) failure,
    required R Function(String message) validating,
    required R Function() unauthenticated,
    required R Function(String message) emailVerificationRequired,
    required R Function(String message) info,
  }) {
    return info(message);
  }
}