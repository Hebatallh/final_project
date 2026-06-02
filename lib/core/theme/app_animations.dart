// import 'package:flutter/material.dart';

// class AppAnimations {
//   AppAnimations._();

//   static const Duration fast = Duration(milliseconds: 150);
//   static const Duration medium = Duration(milliseconds: 300);
//   static const Duration slow = Duration(milliseconds: 600);
//   static const Duration loading = Duration(milliseconds: 1800);

//   static const Curve easeOut = Curves.easeOut;
//   static const Curve easeInOut = Curves.easeInOut;
//   static const Curve easeOutCubic = Curves.easeOutCubic;
//   static const Curve easeInOutCubic = Curves.easeInOutCubic;
//   static const Curve easeOutBack = Curves.easeOutBack;

//   static const Cubic standardCurve = Cubic(0.4, 0, 0.2, 1);
//   static const Cubic emphasizeCurve = Cubic(0.2, 0, 0, 1);

//   static Curve get loadingCurve => easeInOutCubic;
//   static Duration get loadingDuration => loading;

//   static Duration pressScaleDuration = fast;
//   static Curve pressScaleCurve = easeInOut;
// }


import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AppAnimations {
  AppAnimations._();

  // =========================
  // Default Values (القيم الافتراضية العامة)
  // =========================
  static const Duration defaultDuration = Duration(milliseconds: 700);
  static const Curve defaultCurve = Curves.easeOut;

  /// 1. أنميشن مخصص للشعار (صعود هيدروليكي + دوران مرن + وميض دوري مستمر)
   static Widget logoAnimation({
    required Widget child,
    double beginSlide = 0.6,   // 👈 الحفاظ على نفس مسافة القذف المحددة في دالتكِ (0.6)
    double beginRotate = -0.6, // 👈 الحفاظ على نفس زاوية الدوران القوية المحددة في دالتكِ (-0.6)
  }) {
    return child
        .animate()
        // 1️⃣ حركات الدخول الأساسية (تعمل بالتوازي طبق الأصل من دالتكِ المفضلة)
        .slideY(
          begin: beginSlide,
          end: 0,
          duration: const Duration(milliseconds: 850),
          curve: Curves.easeOutBack, // الارتداد الميكانيكي الفخم والهيدروليكي عند الاستقرار
        )
        .rotate(
          begin: beginRotate,
          end: 0,
          duration: const Duration(milliseconds: 850),
          curve: Curves.easeOutCubic, // انسيابية الدوران التامة والناعمة
        )
        .fadeIn(
          duration: const Duration(milliseconds: 600), // الظهور التدريجي المريح للعين خلال 600 ملي ثانية
        )

        // 2️⃣ الإضافة الاحترافية للـ Shimmer (تعمل تلقائياً وبشكل دوري مستمر بعد استقرار الأيقونة)
        .then() 
        .shimmer(
          duration: const Duration(milliseconds: 3000), // يمر الطيف الضوئي كل 3 ثوانٍ بنعومة
          color: Colors.white.withValues(alpha: 0.22),  // كثافة ضوئية متوازنة تبرز فخامة الـ Gradient
          angle: 0.785, // 🔥 لمسة احترافية: جعل زاوية مرور الوميض مائلة بدقة (45 درجة) كالأصل
          size: 0.35,   // 🔥 لمسة احترافية: تضييق حزام الوميض ليعطي انعكاس كريستالي حاد فخم جداً
        );
  }

  /// 2. أنميشن الإزاحة الأفقية (تأثير الدخول من اليمين أو اليسار مع الظهور)
  static Widget slideInX({
    required Widget child,
    required double begin, // -0.3 لليسار، 0.3 لليمين كما في الأصل
    required Duration delay,
    Duration duration = defaultDuration,
    Curve curve = defaultCurve,
  }) {
    return child
        .animate(delay: delay)
        .slideX(begin: begin, end: 0, duration: duration, curve: curve)
        .fadeIn(duration: const Duration(milliseconds: 600));
  }

  /// 3. أنميشن الإزاحة العمودية (تأثير الشلال الصاعد من الأسفل للأعلى)
  static Widget slideInY({
    required Widget child,
    required double begin,
    required Duration delay,
    Duration duration = defaultDuration,
    Curve curve = defaultCurve,
  }) {
    return child
        .animate(delay: delay)
        .slideY(begin: begin, end: 0, duration: duration, curve: curve)
        .fadeIn(duration: const Duration(milliseconds: 600));
  }

  /// 4. الظهور التدريجي فقط (مثل رابط نسيت كلمة المرور والخط الفاصل)
  static Widget fadeIn({
    required Widget child,
    required Duration delay,
    Duration duration = const Duration(milliseconds: 500),
  }) {
    return child.animate(delay: delay).fadeIn(duration: duration);
  }
}