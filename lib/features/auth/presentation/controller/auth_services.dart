// lib/features/auth/data/auth_service.dart

import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'auth_results.dart'; // تأكد من المسار الصحيح

abstract class IAuthService {
  Future<AuthResult<User>> signInWithEmail(String email, String password);
  Future<AuthResult<User>> signUpWithEmail(
    String username,
    String email,
    String password,
    String confirmPassword,
  );
  Future<void> signOut();
  Future<AuthResult<void>> sendPasswordResetEmail(String email);
  Future<AuthResult<void>> sendEmailVerification();
  Future<bool> isAdmin(); // دالة للتحقق من الأدمن
  User? get currentUser;
  Stream<AuthResult<User>> get authStateChanges;
}

class FirebaseAuthService implements IAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  User? get currentUser => _auth.currentUser;

  @override
  Stream<AuthResult<User>> get authStateChanges {
    return _auth.authStateChanges().map((user) {
      if (user == null) return const AuthFailure('No user signed in');
      return AuthSuccess(user);
    });
  }

  @override
  Future<AuthResult<User>> signInWithEmail(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = credential.user;

      if (user != null && !user.emailVerified) {
        await _auth.signOut();
        return const AuthFailure('Please verify your email before logging in.');
      }
      return AuthSuccess(user!);
    } on FirebaseAuthException catch (e) {
      return AuthFailure(_mapFirebaseError(e.code));
    } catch (e) {
      return const AuthFailure('An unexpected error occurred.');
    }
  }

  @override
  Future<AuthResult<User>> signUpWithEmail(
    String username,
    String email,
    String password,
    String confirmPassword,
  ) async {
    if (password != confirmPassword) {
      return const AuthFailure('Passwords do not match');
    }

    final cleanUsername = username.trim();
    final cleanEmail = email.trim();

    try {
      // 1. التحقق من أن الـ username غير مستخدم
      final usernameCheck = await _firestore
          .collection('users')
          .where('username', isEqualTo: cleanUsername)
          .get();

      if (usernameCheck.docs.isNotEmpty) {
        return const AuthFailure('Username already exists');
      }

      // 2. إنشاء المستخدم في Auth
      final credential = await _auth.createUserWithEmailAndPassword(
        email: cleanEmail,
        password: password,
      );
      final user = credential.user!;

      // 3. تحديد الدور (أول مستخدم admin)
      final allUsers = await _firestore.collection('users').limit(1).get();
      final role = allUsers.docs.isEmpty ? 'admin' : 'user';

      // 4. كتابة البيانات في Firestore (مع تضمين الحقول المطلوبة في الـ Rules)
      try {
        await _firestore.collection('users').doc(user.uid).set({
          'uid': user.uid,
          'username': cleanUsername,
          'email': cleanEmail,
          'role': role, // ✅ تم تفعيل الحقل
          'created_at': FieldValue.serverTimestamp(),
        });
        print('✅ User created in Firestore with role: $role');
      } catch (e) {
        print('❌ خطأ في Firestore: $e');
        await user.delete(); // Rollback في حال فشل الكتابة
        return const AuthFailure('Failed to create user profile.');
      }

      await user.sendEmailVerification();
      return AuthSuccess(user);

    } on FirebaseAuthException catch (e) {
      return AuthFailure(_mapFirebaseError(e.code));
    } catch (e) {
      return AuthFailure('Unexpected error: $e');
    }
  }

  @override
  Future<bool> isAdmin() async {
    final user = _auth.currentUser;
    if (user == null) return false;
    final doc = await _firestore.collection('users').doc(user.uid).get();
    return doc.exists && doc.data()?['role'] == 'admin';
  }

  String _mapFirebaseError(String code) {
    switch (code) {
 case 'user-not-found': return 'No user found with this email.';
      case 'wrong-password': return 'Wrong password provided.';
      case 'email-already-in-use': return 'This email is already registered.';
      case 'weak-password': return 'Password is too weak.';
      default: return 'Authentication failed.';
    }
  }

  @override
  Future<void> signOut() => _auth.signOut();
  
  // ... باقي الدوال (sendPasswordResetEmail, sendEmailVerification) ...
  @override
  Future<AuthResult<void>> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
      return const AuthSuccess(null);
    } catch (e) { return const AuthFailure('Error'); }
  }

  @override
  Future<AuthResult<void>> sendEmailVerification() async {
    try {
      await _auth.currentUser?.sendEmailVerification();
      return const AuthSuccess(null);
    } catch (e) { return const AuthFailure('Error'); }
  }
}