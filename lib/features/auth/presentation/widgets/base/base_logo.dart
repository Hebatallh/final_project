import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';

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
  Color? get iconColor => AppColors.surface;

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
        errorBuilder: (_, _, _) => const Icon(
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