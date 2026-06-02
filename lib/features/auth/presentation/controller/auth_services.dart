import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'auth_results.dart';

abstract class IAuthService {
  Future<AuthResult<User?>> signInWithEmail(
    String email,
    String password,
  );

  Future<AuthResult<User?>> signUpWithEmail(
    String username,
    String email,
    String password,
    String confirmPassword,
  );

  Future<void> signOut();

  Future<AuthResult<void>> sendPasswordResetEmail(
    String email,
  );

  Future<AuthResult<void>> sendEmailVerification();

  Future<bool> isAdmin();

  User? get currentUser;

  Stream<AuthResult<User?>> get authStateChanges;
}

class FirebaseAuthService implements IAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  User? get currentUser => _auth.currentUser;

  @override
  Stream<AuthResult<User?>> get authStateChanges {
    return _auth.authStateChanges().map((user) {
      if (user == null) {
        return const AuthUnauthenticated<User?>();
      }

      return AuthSuccess(user);
    });
  }

  @override
  Future<AuthResult<User?>> signInWithEmail(
    String email,
    String password,
  ) async {
    try {
      final credential =
          await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final user = credential.user;

      if (user == null) {
        return const AuthFailure(
          'Failed to retrieve user information.',
        );
      }

      /// تحديث بيانات المستخدم من Firebase
      await user.reload();

      final refreshedUser = _auth.currentUser;

      if (refreshedUser == null) {
        return const AuthFailure(
          'Failed to retrieve user information.',
        );
      }

      /// التحقق من تفعيل البريد الإلكتروني
      if (!refreshedUser.emailVerified) {
        await _auth.signOut();

        return const AuthEmailVerificationRequired<User?>(
          'Please verify your email before logging in.',
        );
      }

      return AuthSuccess(refreshedUser);
    } on FirebaseAuthException catch (e) {
      return AuthFailure(
        _mapFirebaseError(e.code),
        code: e.code,
      );
    } catch (e) {
      return AuthFailure(
        'Unexpected error: ${e.toString()}',
      );
    }
  }

  @override
  Future<AuthResult<User?>> signUpWithEmail(
    String username,
    String email,
    String password,
    String confirmPassword,
  ) async {
    if (password != confirmPassword) {
      return const AuthFailure(
        'Passwords do not match',
      );
    }

    try {
      /// التحقق من عدم تكرار اسم المستخدم
      final usernameCheck = await _firestore
          .collection('users')
          .where(
            'username',
            isEqualTo: username.trim(),
          )
          .get();

      if (usernameCheck.docs.isNotEmpty) {
        return const AuthFailure(
          'Username already exists',
        );
      }

      /// إنشاء الحساب
      final credential =
          await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final user = credential.user;

      if (user == null) {
        return const AuthFailure(
          'Failed to create account.',
        );
      }

      /// أول مستخدم يصبح Admin
      final allUsers =
          await _firestore.collection('users').limit(1).get();

      final role =
          allUsers.docs.isEmpty ? 'admin' : 'user';

      /// حفظ بيانات المستخدم
      await _firestore
          .collection('users')
          .doc(user.uid)
          .set({
        'uid': user.uid,
        'username': username.trim(),
        'email': email.trim(),
        'role': role,
        'created_at': FieldValue.serverTimestamp(),
      });

      /// إرسال رسالة التحقق
      await user.sendEmailVerification();

      return AuthSuccess(user);
    } on FirebaseAuthException catch (e) {
      return AuthFailure(
        _mapFirebaseError(e.code),
        code: e.code,
      );
    } catch (e) {
 return AuthFailure(
        'Unexpected error: ${e.toString()}',
      );
    }
  }

  @override
  Future<bool> isAdmin() async {
    final user = _auth.currentUser;

    if (user == null) {
      return false;
    }

    final doc = await _firestore
        .collection('users')
        .doc(user.uid)
        .get(
          const GetOptions(
            source: Source.server,
          ),
        );

    return doc.exists &&
        doc.data()?['role'] == 'admin';
  }

  String _mapFirebaseError(String code) {
    switch (code) {
      case 'user-not-found':
        return 'No user found with this email.';

      case 'wrong-password':
        return 'Wrong password provided.';

      case 'email-already-in-use':
        return 'This email is already registered.';

      case 'weak-password':
        return 'Password is too weak.';

      case 'invalid-email':
        return 'Invalid email format.';

      case 'invalid-credential':
        return 'Invalid credentials.';

      case 'too-many-requests':
        return 'Too many requests. Try again later.';

      default:
        return 'Authentication failed: $code';
    }
  }

  @override
  Future<void> signOut() async {
    await _auth.signOut();
  }

  @override
  Future<AuthResult<void>> sendPasswordResetEmail(
    String email,
  ) async {
    try {
      await _auth.sendPasswordResetEmail(
        email: email.trim(),
      );

      return const AuthSuccess(null);
    } catch (_) {
      return const AuthFailure(
        'Failed to send reset email.',
      );
    }
  }

  @override
  Future<AuthResult<void>> sendEmailVerification() async {
    try {
      await _auth.currentUser?.sendEmailVerification();

      return const AuthSuccess(null);
    } catch (_) {
      return const AuthFailure(
        'Failed to send verification.',
      );
    }
  }
}