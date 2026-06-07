// lib/features/admin/presentation/controllers/dashboard_state_controller.dart

import 'package:flutter/material.dart';

/// 📦 نموذج البيانات الذي نقارن بين الحالتين
class DashboardDiff {
  final int scansToday;
  final int flaggedCases;
  final double aiAccuracy;
  final int totalScans;
  final int globalCountries;

  const DashboardDiff({
    required this.scansToday,
    required this.flaggedCases,
    required this.aiAccuracy,
    required this.totalScans,
    required this.globalCountries,
  });
}

/// 🧠 المتحكم الرئيسي في حالة لوحة التحكم
class DashboardStateController extends ChangeNotifier {
  DashboardDiff? _oldData;
  DashboardDiff? _currentData;

  // ─── Getters ──────────────────────────────────────────────
  DashboardDiff? get currentData => _currentData;

  // ─── الإعداد الأولي ──────────────────────────────────────
  void init(DashboardDiff initialData) {
    _currentData = initialData;
    _oldData = initialData; // نجعل الحالتين متطابقتين لمنع الأنيميشن عند التحميل
    notifyListeners();
  }

  // ─── تحديث البيانات ──────────────────────────────────────
  void update(DashboardDiff newData) {
    _oldData = _currentData;
    _currentData = newData;
    notifyListeners();
  }

  // ─── التحقق من التغييرات (Checks) ──────────────────────
  bool scansUpdated() {
    if (_oldData == null || _currentData == null) return false;
    return _oldData!.scansToday != _currentData!.scansToday;
  }

  bool flaggedUpdated() {
    if (_oldData == null || _currentData == null) return false;
    return _oldData!.flaggedCases != _currentData!.flaggedCases;
  }

  bool accuracyUpdated() {
    if (_oldData == null || _currentData == null) return false;
    return _oldData!.aiAccuracy != _currentData!.aiAccuracy;
  }

  bool totalScansUpdated() {
    if (_oldData == null || _currentData == null) return false;
    return _oldData!.totalScans != _currentData!.totalScans;
  }

  bool globalCountriesUpdated() {
    if (_oldData == null || _currentData == null) return false;
    return _oldData!.globalCountries != _currentData!.globalCountries;
  }

  bool hasAnyChange() {
    return scansUpdated() ||
           flaggedUpdated() ||
           accuracyUpdated() ||
           totalScansUpdated() ||
           globalCountriesUpdated();
  }

  // ─── دلتا (التغيير الفعلي) ──────────────────────────────
  int get scansDelta {
    if (_oldData == null || _currentData == null) return 0;
    return _currentData!.scansToday - _oldData!.scansToday;
  }

  int get flaggedDelta {
    if (_oldData == null || _currentData == null) return 0;
    return _currentData!.flaggedCases - _oldData!.flaggedCases;
  }

  double get accuracyDelta {
    if (_oldData == null || _currentData == null) return 0;
    return _currentData!.aiAccuracy - _oldData!.aiAccuracy;
  }

  int get totalScansDelta {
    if (_oldData == null || _currentData == null) return 0;
    return _currentData!.totalScans - _oldData!.totalScans;
  }

  int get globalCountriesDelta {
    if (_oldData == null || _currentData == null) return 0;
    return _currentData!.globalCountries - _oldData!.globalCountries;
  }

  // ─── تنظيف الموارد ───────────────────────────────────────
  @override
  void dispose() {
    // لا توجد موارد خاصة للتخلص منها حاليًا
    super.dispose();
  }
}