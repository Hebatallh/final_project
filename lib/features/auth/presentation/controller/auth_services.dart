import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'auth_results.dart';

abstract class IAuthService {
  Future<AuthResult<User?>> signInWithEmail(String email, String password);

  Future<AuthResult<User?>> signUpWithEmail(
    String username,
    String email,
    String password,
    String confirmPassword,
  );

  Future<void> signOut();

  Future<AuthResult<void>> sendPasswordResetEmail(String email);

  Future<AuthResult<User?>> sendEmailVerification();

  Future<bool> reloadAndCheckEmailVerification();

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
    return _auth.userChanges().map((user) {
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
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final user = credential.user;

      if (user == null) {
        return const AuthFailure<User?>('Failed to retrieve user information.');
      }

      await user.reload();

      final refreshedUser = _auth.currentUser;

      if (refreshedUser == null) {
        return const AuthFailure<User?>('Failed to retrieve user information.');
      }

      if (!refreshedUser.emailVerified) {
        await _auth.signOut();
        return const AuthEmailVerificationRequired<User?>(
          'Please verify your email before logging in.',
        );
      }

      return AuthSuccess(refreshedUser);
    } on FirebaseAuthException catch (e) {
      return AuthFailure<User?>(_mapFirebaseError(e.code), code: e.code);
    } catch (e) {
      return AuthFailure<User?>(e.toString());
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
      return const AuthFailure<User?>('Passwords do not match');
    }

    try {
      final normalizedUsername = username.trim().toLowerCase();

      final usernameCheck = await _firestore
          .collection('users')
          .where('username_lower', isEqualTo: normalizedUsername)
          .get();

      if (usernameCheck.docs.isNotEmpty) {
        return const AuthFailure<User?>('Username already exists');
      }

      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final user = credential.user;

      if (user == null) {
        return const AuthFailure<User?>('Failed to create account.');
      }

      await user.reload();

      final allUsers = await _firestore.collection('users').limit(1).get();

      final role = allUsers.docs.isEmpty ? 'admin' : 'user';

      await _firestore.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'username': username.trim(),
        'username_lower': normalizedUsername,
        'email': email.trim(),
        'role': role,
        'created_at': FieldValue.serverTimestamp(),
      });

      if (!user.emailVerified) {
        await user.sendEmailVerification();
        await user.reload();
      }

      return AuthEmailVerificationRequired<User?>(
        'Verification email sent successfully.',
        data: user,
      );
    } on FirebaseAuthException catch (e) {
      return AuthFailure<User?>(_mapFirebaseError(e.code), code: e.code);
    } catch (e) {
      return AuthFailure<User?>(e.toString());
    }
  }

  @override
  Future<bool> isAdmin() async {
    final user = _auth.currentUser;
    if (user == null) return false;

    final doc = await _firestore
        .collection('users')
        .doc(user.uid)
        .get(const GetOptions(source: Source.server));

    return doc.exists && doc.data()?['role'] == 'admin';
  }

  @override
  Future<bool> reloadAndCheckEmailVerification() async {
    final user = _auth.currentUser;
    if (user == null) return false;

    await user.reload();
    final refreshedUser = _auth.currentUser;
    return refreshedUser?.emailVerified ?? false;
  }

  @override
  Future<void> signOut() async {
    await _auth.signOut();
  }

  @override
  Future<AuthResult<User?>> sendEmailVerification() async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        return const AuthFailure<User?>('User not found.');
      }

      await user.sendEmailVerification();
      return const AuthInfo<User?>('Verification email sent successfully.');
    } on FirebaseAuthException catch (e) {
      return AuthFailure<User?>(_mapFirebaseError(e.code), code: e.code);
    } catch (e) {
      return AuthFailure<User?>(e.toString());
    }
  }

  @override
  Future<AuthResult<void>> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
      return const AuthSuccess<void>(null);
    } on FirebaseAuthException catch (e) {
      return AuthFailure<void>(_mapFirebaseError(e.code), code: e.code);
    } catch (_) {
      return const AuthFailure<void>('Failed to send reset email.');
    }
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
}
