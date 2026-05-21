// lib/core/services/auth_service.dart
import 'package:firebase_auth/firebase_auth.dart';

/// واجهة خدمة المصادقة – تسمح بتبديل التنفيذ بسهولة (Firebase، API، اختبارات…)
abstract class IAuthService {
  Future<UserCredential> signInWithEmail(String email, String password);
  Future<UserCredential> signUpWithEmail(String email, String password);
  Future<void> signOut();
  Future<void> sendPasswordResetEmail(String email);
  Future<void> sendEmailVerification();
  User? get currentUser;
  Stream<User?> get authStateChanges;
}

/// تنفيذ الخدمة باستخدام Firebase Authentication
class FirebaseAuthService implements IAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  User? get currentUser => _auth.currentUser;

  @override
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// تسجيل الدخول بالبريد وكلمة المرور
  /// - يمنع الدخول إذا لم يؤكد المستخدم بريده الإلكتروني
  @override
  Future<UserCredential> signInWithEmail(String email, String password) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    // أمان إضافي: تحقق من تأكيد البريد الإلكتروني
    final user = credential.user;
    if (user == null || !user.emailVerified) {
      await _auth.signOut();
      throw FirebaseAuthException(
        code: 'email-not-verified',
        message: 'Please verify your email before logging in.',
      );
    }

    return credential;
  }

  /// إنشاء حساب جديد
  /// - يرسل رابط تأكيد البريد الإلكتروني تلقائياً
  @override
  Future<UserCredential> signUpWithEmail(String email, String password) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    await credential.user?.sendEmailVerification();
    return credential;
  }

  /// تسجيل الخروج
  @override
  Future<void> signOut() => _auth.signOut();

  /// إرسال رابط إعادة تعيين كلمة المرور
  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await _auth.sendPasswordResetEmail(email: email.trim());
  }

  /// إرسال رابط تأكيد البريد الإلكتروني (للمستخدم الحالي)
  @override
  Future<void> sendEmailVerification() async {
    await _auth.currentUser?.sendEmailVerification();
  }
}
