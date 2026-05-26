// lib/core/services/auth_service.dart

import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract class IAuthService {
  Future<UserCredential> signInWithEmail(String email, String password);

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

class FirebaseAuthService implements IAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  User? get currentUser => _auth.currentUser;

  @override
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // 🔐 تسجيل الدخول
  @override
  Future<UserCredential> signInWithEmail(String email, String password) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final user = credential.user;

    if (user == null) {
      throw FirebaseAuthException(
        code: 'user-null',
        message: 'Login failed',
      );
    }

    // 🔄 إعادة تحميل حالة المستخدم لضمان emailVerified محدثة
    await user.reload();
    final refreshedUser = _auth.currentUser;

    if (refreshedUser == null || !refreshedUser.emailVerified) {
      await _auth.signOut();
      throw FirebaseAuthException(
        code: 'email-not-verified',
        message: 'Please verify your email before logging in.',
      );
    }

    return credential;
  }

  // 🧠 إنشاء حساب جديد
  @override
  Future<UserCredential> signUpWithEmail(
    String username,
    String email,
    String password,
    String confirmPassword,
  ) async {
    // 1. تحقق من كلمات المرور
    if (password != confirmPassword) {
      throw FirebaseAuthException(
        code: 'password-mismatch',
        message: 'Passwords do not match',
      );
    }

    final cleanUsername = username.trim();
    final cleanEmail = email.trim();

    // 2. تحقق من username (مبدئي - الأفضل Cloud Function لاحقًا)
    final usernameCheck = await _firestore
        .collection('users')
        .where('username', isEqualTo: cleanUsername)
        .get();

    if (usernameCheck.docs.isNotEmpty) {
      throw FirebaseAuthException(
        code: 'username-already-exists',
        message: 'Username already exists',
      );
    }

    // 3. إنشاء المستخدم في Auth
    final credential = await _auth.createUserWithEmailAndPassword(
      email: cleanEmail,
      password: password,
    );

    final user = credential.user;

    if (user == null) {
      throw FirebaseAuthException(
        code: 'user-null',
        message: 'User creation failed',
      );
    }

    // 4. إنشاء document في Firestore (User role فقط)
try {
  await _firestore.collection('users').doc(user.uid).set({
    'uid': user.uid,
    'username': username.trim(),
    'email': email.trim(),
    'role': 'user',
    'created_at': FieldValue.serverTimestamp(),
  });
} catch (e) {
  debugPrint('Firestore write error: $e');
  // يمكنك إعادة رمي الخطأ إذا أردت
}

    // 5. إرسال verification email
    await user.sendEmailVerification();

    return credential;
  }

  // 🚪 تسجيل خروج
  @override
  Future<void> signOut() => _auth.signOut();

  // 🔁 إعادة تعيين كلمة المرور
  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await _auth.sendPasswordResetEmail(email: email.trim());
  }

  // 📩 إرسال تأكيد الإيميل
  @override
  Future<void> sendEmailVerification() async {
    final user = _auth.currentUser;
    if (user != null) {
      await user.sendEmailVerification();
    }
  }
}