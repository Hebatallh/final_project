import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AppAnimations {
  AppAnimations._();

  // ==========================================
  // 🌟 القيم الافتراضية المطابقة لأصل الشلال
  // ==========================================
  static const Duration defaultDuration = Duration(milliseconds: 700);
  static const Curve defaultCurve = Curves.easeOut;

  /// 1️⃣ أنميشن مخصص للشعار (صعود هيدروليكي + دوران مرن + وميض دوري مستمر)
  static Widget logoAnimation({
    required Widget child,
    double beginSlide = 0.6,   
    double beginRotate = -0.6, 
  }) {
    return child
        .animate()
        .slideY(
          begin: beginSlide,
          end: 0,
          duration: const Duration(milliseconds: 850),
          curve: Curves.easeOutBack, 
        )
        .rotate(
          begin: beginRotate,
          end: 0,
          duration: const Duration(milliseconds: 850),
          curve: Curves.easeOutCubic, 
        )
        .fadeIn(
          duration: const Duration(milliseconds: 600), 
        )
        .then() 
        .shimmer(
          duration: const Duration(milliseconds: 3000), 
          color: Colors.white.withValues(alpha: 0.22),  
          angle: 0.785, 
          size: 0.35,   
        );
  }


static Widget logoGlowAnimation({
  required Widget child,
}) {
  return child
      .animate()
      .slideY(
        begin: 0.6,
        end: 0,
        duration: const Duration(milliseconds: 850),
        curve: Curves.easeOutBack,
      )
      .rotate(
        begin: -0.9,
        end: 0,
        duration: const Duration(milliseconds: 850),
        curve: Curves.easeOutCubic,
      )
      .fadeIn(
        duration: const Duration(milliseconds: 600),
      );
}

  /// 2️⃣ أنميشن الإزاحة الأفقية الموحد (تأثير شلال الدخول الجانبي)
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

  /// 3️⃣ أنميشن الإزاحة العمودية الموحد (تأثير شلال الصعود الرأسي للأزرار)
  static Widget slideInY({
    required Widget child,
    required double begin, // 0.4 أو 0.3 للصعود
    required Duration delay,
    Duration duration = defaultDuration,
    Curve curve = defaultCurve,
  }) {
    return child
        .animate(delay: delay)
        .slideY(begin: begin, end: 0, duration: duration, curve: curve)
        .fadeIn(duration: const Duration(milliseconds: 600));
  } 

  /// 4️⃣ الظهور التدريجي الصامت فقط (بدون حركة إزاحة)
  static Widget fadeIn({
    required Widget child,
    required Duration delay,
    Duration duration = const Duration(milliseconds: 500),
  }) {
    return child.animate(delay: delay).fadeIn(duration: duration);
  }


  static Widget headerAnimation({
  required Widget child,
  Duration delay = const Duration(milliseconds: 150),
}) {
  return child
      .animate(delay: delay)
      .slideY(
        begin: 0.25,
        end: 0,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeOutCubic,
      )
      .fadeIn(
        duration: const Duration(milliseconds: 500),
      );
}



static Widget buttonAnimation({
  required Widget child,
  Duration delay = const Duration(milliseconds: 400),
}) {
  return child
      .animate(delay: delay)
      .slideY(
        begin: 0.35,
        end: 0,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeOutBack,
      )
      .fadeIn(
        duration: const Duration(milliseconds: 500),
      );
}
static Widget footerAnimation({
  required Widget child,
  Duration delay = const Duration(milliseconds: 500),
}) {
  return child
      .animate(delay: delay)
      .fadeIn(
        duration: const Duration(milliseconds: 700),
      );
}



static Widget cardAnimation({
  required Widget child,
}) {
  return child
      .animate()
      .scale(
        begin: const Offset(0.96, 0.96),
        end: const Offset(1, 1),
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeOutBack,
      )
      .fadeIn(
        duration: const Duration(milliseconds: 500),
      );
}



static Widget pulse({
  required Widget child,
}) {
  return child
      .animate(
        onPlay: (controller) => controller.repeat(),
      )
      .scale(
        begin: const Offset(1, 1),
        end: const Offset(1.04, 1.04),
        duration: const Duration(milliseconds: 1500),
      )
      .then()
      .scale(
        begin: const Offset(1.04, 1.04),
        end: const Offset(1, 1),
        duration: const Duration(milliseconds: 1500),
      );
}


  static const Duration buttonScaleDuration = Duration(milliseconds: 140);
  static const Curve buttonScaleCurve = Curves.easeOutCubic;
  static const double pressedScale = 0.96;
  static const double normalScale = 1.0;
}