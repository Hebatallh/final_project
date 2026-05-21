// lib/core/services/auth_service.dart

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// واجهة خدمة المصادقة
abstract class IAuthService {

  Future<UserCredential> signInWithEmail(
    String email,
    String password,
  );

  Future<UserCredential> signUpWithEmail(
    String username,
    String email,
    String password,
    String confirmPassword,
  );

  Future<void> signOut();

  Future<void> sendPasswordResetEmail(String email);

  Future<void> sendEmailVerification();

  User? get currentUser;

  Stream<User?> get authStateChanges;
}

/// تنفيذ الخدمة باستخدام Firebase Authentication + Firestore
class FirebaseAuthService implements IAuthService {

  final FirebaseAuth _auth = FirebaseAuth.instance;

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  @override
  User? get currentUser => _auth.currentUser;

  @override
  Stream<User?> get authStateChanges =>
      _auth.authStateChanges();

  /// تسجيل الدخول
  @override
  Future<UserCredential> signInWithEmail(
    String email,
    String password,
  ) async {

    final credential =
        await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final user = credential.user;

    // تحقق من تفعيل البريد الإلكتروني
    if (user == null || !user.emailVerified) {

      await _auth.signOut();

      throw FirebaseAuthException(
        code: 'email-not-verified',
        message:
            'Please verify your email before logging in.',
      );
    }

    return credential;
  }

  /// إنشاء حساب جديد
  @override
  Future<UserCredential> signUpWithEmail(
    String username,
    String email,
    String password,
    String confirmPassword,
  ) async {

    // تحقق من تطابق كلمات المرور
    if (password != confirmPassword) {

      throw FirebaseAuthException(
        code: 'password-mismatch',
        message: 'Passwords do not match',
      );
    }

    // تحقق من أن اسم المستخدم غير مستخدم
    final usernameCheck = await _firestore
        .collection('users')
        .where(
          'username',
          isEqualTo: username.trim(),
        )
        .get();

    if (usernameCheck.docs.isNotEmpty) {

      throw FirebaseAuthException(
        code: 'username-already-exists',
        message: 'Username already exists',
      );
    }

    // إنشاء الحساب
    final credential =
        await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final user = credential.user;

    if (user == null) {

      throw FirebaseAuthException(
        code: 'user-null',
        message: 'User creation failed',
      );
    }

    // 🔥 أول مستخدم يصبح Admin تلقائياً
    final usersSnapshot =
        await _firestore
            .collection('users')
            .limit(1)
            .get();

    final role =
        usersSnapshot.docs.isEmpty
            ? 'admin'
            : 'user';

    // حفظ بيانات المستخدم في Firestore
    await _firestore
        .collection('users')
        .doc(user.uid)
        .set({

      'uid': user.uid,

      'username': username.trim(),

      'email': email.trim(),

      'role': role,

      'createdAt': Timestamp.now(),
    });

    // إرسال رابط تفعيل البريد الإلكتروني
    await user.sendEmailVerification();

    return credential;
  }

  /// تسجيل الخروج
  @override
  Future<void> signOut() async {

    await _auth.signOut();
  }

  /// إعادة تعيين كلمة المرور
  @override
  Future<void> sendPasswordResetEmail(
    String email,
  ) async {

    await _auth.sendPasswordResetEmail(
      email: email.trim(),
    );
  }

  /// إرسال رابط تفعيل البريد الإلكتروني
  @override
  Future<void> sendEmailVerification() async {

    await _auth.currentUser
        ?.sendEmailVerification();
  }
}