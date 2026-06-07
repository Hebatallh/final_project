// lib/features/home/presentation/controllers/home_controller.dart

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HomeController extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String _userName = 'Loading...';
  bool _isLoading = true;

  String get userName => _userName;
  bool get isLoading => _isLoading;

  HomeController() {
    _loadUserData();
  }

  void _loadUserData() {
    final user = _auth.currentUser;
    if (user == null) {
      _userName = 'Guest';
      _isLoading = false;
      notifyListeners();
      return;
    }

    _firestore.collection('users').doc(user.uid).snapshots().listen((doc) {
      if (doc.exists) {
        final data = doc.data();
        // تفضيل username على name حسب هيكل قاعدة بياناتك
        _userName = data?['username'] ?? data?['name'] ?? 'User';
      } else {
        _userName = 'User';
      }
      _isLoading = false;
      notifyListeners();
    });
  }
}
