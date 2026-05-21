// lib/core/mixins/loading_guard.dart
import 'package:flutter/material.dart';

/// Mixin يوفر حماية ضد الضغط المتكرر على الأزرار
/// 
/// يمنع تنفيذ أي عملية غير متزامنة إذا كانت العملية السابقة
/// لا تزال جارية، مما يمنع تكرار الطلبات والأخطاء.
///
/// ## طريقة الاستخدام:
///
/// ```dart
/// class MyController extends ChangeNotifier with LoadingGuard {
///   Future<void> doSomething() {
///     return runWithLoading(
///       whenBusy: null, // أو قيمة افتراضية عند الانشغال
///       action: () async {
///         // ... العملية الفعلية
///       },
///     );
///   }
/// }
/// ```
/// 
mixin LoadingGuard on ChangeNotifier {
  bool _isLoading = false;

  /// حالة التحميل الحالية (تستخدم لتعطيل الأزرار وإظهار مؤشر)
  bool get isLoading => _isLoading;

  /// ينفذ [action] بأمان مع ضمان عدم إعادة التشغيل أثناء التحميل
  /// 
  /// إذا كان isLoading = true، يرجع [whenBusy] فوراً.
  /// بعد انتهاء العملية (نجاحاً أو فشلاً) يعيد isLoading إلى false.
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

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}