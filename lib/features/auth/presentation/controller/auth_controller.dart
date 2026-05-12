import 'package:flutter/material.dart';

abstract class AuthController extends ChangeNotifier {
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<T> runWithLoading<T>({
    required T whenBusy,
    required Future<T> Function() action,
  }) async {
    if (_isLoading) return whenBusy;

    _setLoading(true);
    try {
      return await action();
    } finally {
      _setLoading(false);
    }
  }

  void emit() => notifyListeners();

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
