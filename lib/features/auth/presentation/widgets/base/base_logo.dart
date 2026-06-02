// import 'package:flutter/material.dart';
// import 'package:finalproject/core/theme/app_raduis.dart';
// import 'package:finalproject/core/theme/app_shadows.dart';

// /// ==========================================================
// /// Base Logo (Abstract)
// /// نسخة نهائية متوافقة مع Design System وتدعم الـ Null Safety
// /// ==========================================================
// abstract class BaseLogo extends StatelessWidget {
//   final double? height;
//   final double? width;
//   final double defaultSize;
//   final BoxFit fit;
//   final BorderRadius? borderRadius; // تم تغييرها لتكون Nullable
//   final BoxShape shape;
//   final double shadowIntensity;
//   final List<BoxShadow>? shadows;   // تم تغييرها لتكون Nullable

//   const BaseLogo({
//     super.key,
//     this.height,
//     this.width,
//     this.defaultSize = 120,
//     this.fit = BoxFit.contain,
//     this.borderRadius, // لا قيمة افتراضية هنا
//     this.shape = BoxShape.rectangle,
//     this.shadowIntensity = 0.3,
//     this.shadows,      // لا قيمة افتراضية هنا
//   });

//   /// مسار الصورة (يجب تحديده في الكلاس الوارث)
//   String get imagePath;

//   @override
//   Widget build(BuildContext context) {
//     final effectiveHeight = height ?? defaultSize;
//     final effectiveWidth = width ?? defaultSize;
    
//     // تطبيق قيم نظام التصميم في حال لم يرسل الكلاس الابن قيم مخصصة
//     final effectiveRadius = borderRadius ?? AppRadius.instance.button;
//     final effectiveShadows = shadows ?? AppShadows.instance.card;

//     final image = Image.asset(
//       imagePath,
//       fit: fit,
//       width: effectiveWidth,
//       height: effectiveHeight,
//       errorBuilder: (context, error, stackTrace) => 
//           const Icon(Icons.broken_image, color: Colors.grey),
//     );

//     final appliedShadows = effectiveShadows
//         .map(
//           (s) => s.copyWith(
//             blurRadius: s.blurRadius * shadowIntensity,
//             spreadRadius: s.spreadRadius * shadowIntensity,
//             color: s.color.withValues(
//               alpha: (s.color.a * shadowIntensity).clamp(0.0, 1.0),
//             ),
//           ),
//         )
//         .toList();

//     return Container(
//       height: effectiveHeight,
//       width: effectiveWidth,
//       decoration: BoxDecoration(
//         shape: shape,
//         // نستخدم effectiveRadius للتأكد من تطبيق القيمة دائماً
//         borderRadius: shape == BoxShape.rectangle ? effectiveRadius : null,
//         boxShadow: appliedShadows,
//       ),
//       child: shape == BoxShape.circle
//           ? ClipOval(child: image)
//           : ClipRRect(borderRadius: effectiveRadius, child: image),
//     );
//   }
// }

import 'package:flutter/material.dart';

abstract class BaseLogo extends StatelessWidget {
  final double? height;
  final double? width;

  const BaseLogo({
    super.key,
    this.height,
    this.width,
  });

  // خصائص افتراضية قابلة للتخصيص في الكلاسات الابنة
  double get defaultSize => 120;
  
  // إذا كنت تستخدمين صورة، مرري مسارها هنا، وإذا كنت تستخدمين أيقونة اتركيها فارغة
  String? get imagePath => null;
  
  // إذا كنت تستخدمين أيقونة برمجية (كالشعار الحالي للـ Sign In) مرريها هنا
  IconData? get iconData => null;
  Color? get iconColor => Colors.white;

  BoxFit get fit => BoxFit.contain;
  BorderRadius get borderRadius => BorderRadius.zero;
  List<BoxShadow>? get shadows => null;
  Gradient? get gradient => null; // إضافة دعم التدرج اللوني خلف الشعار
  Color? get backgroundColor => Colors.transparent;
  bool get isCircle => false;

  @override
  Widget build(BuildContext context) {
    // حساب الحجم الموحد للشعار
    final size = height ?? width ?? defaultSize;

    // تحديد المحتوى الداخلي (إما صورة من الـ Assets أو أيقونة برمجية)
    Widget logoContent;

    if (imagePath != null && imagePath!.isNotEmpty) {
      logoContent = Image.asset(
        imagePath!,
        fit: fit,
        width: size,
        height: size,
        errorBuilder: (_, __, ___) => const Icon(
          Icons.image_not_supported_outlined,
          size: 40,
        ),
      );
    } else if (iconData != null) {
      logoContent = Icon(
        iconData,
        size: size * 0.47, // معايرة حجم الأيقونة تلقائياً ليتناسب مع حجم الحاوية الخارجي (كالأصل تماماً)
        color: iconColor,
      );
    } else {
      logoContent = const SizedBox.shrink();
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        gradient: gradient,
        // في فلاتر: إذا كان الـ shape دائرياً، يجب أن يكون الـ borderRadius نال (null) تماماً منعاً لانهيار التطبيق
        borderRadius: isCircle ? null : borderRadius,
        shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
        boxShadow: shadows,
      ),
      // قص المحتويات الداخلية بشكل آمن يتوافق مع طبيعة الشكل هندسياً
      child: isCircle 
          ? ClipOval(child: Center(child: logoContent)) 
          : ClipRRect(borderRadius: borderRadius, child: Center(child: logoContent)),
    );
  }
}