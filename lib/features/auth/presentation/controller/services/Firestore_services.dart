// lib/features/auth/data/firestore_service.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import '../auth_results.dart'; // تأكد من المسار الصحيح

abstract class IFirestoreService {
  Future<AuthResult<void>> saveUserProfile({
    required String uid,
    required String username,
    required String email,
    String? role, // أضفنا الـ role كمعامل اختياري
  });
}

class FirebaseFirestoreService implements IFirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<AuthResult<void>> saveUserProfile({
    required String uid,
    required String username,
    required String email,
    String? role, // هنا يمكننا تمرير الدور إذا أردنا تحديثه
  }) async {
    try {
      // نجهز البيانات التي نريد تحديثها
      final Map<String, dynamic> data = {
        'uid': uid,
        'username': username.trim(),
        'email': email.trim(),
        'role': role,
        'created_at': FieldValue.serverTimestamp(),
      };

      // إذا تم تمرير دور جديد، نضيفه للبيانات
      if (role != null) {
        data['role'] = role;
      }

      await _firestore.collection('users').doc(uid).set(
        data, 
        SetOptions(merge: true), // دمج البيانات لضمان عدم مسح الحقول القديمة
      );
      
      return const AuthSuccess(null);
    } catch (e) {
      return AuthFailure('Failed to save user profile: ${e.toString()}');
    }
  }
}