// lib/core/services/firestore_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';

abstract class IFirestoreService {
  Future<void> saveUserProfile({
    required String uid,
    required String name,
    required String email,
  });
}

class FirebaseFirestoreService implements IFirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<void> saveUserProfile({
    required String uid,
    required String name,
    required String email,
  }) async {
    await _firestore.collection('users').doc(uid).set({
      'name': name.trim(),
      'email': email.trim(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}