import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/app_shadows.dart';

/// ==========================================================
/// Base Logo (Abstract)
/// نسخة نهائية متوافقة مع Design System وتدعم الـ Null Safety
/// ==========================================================
abstract class BaseLogo extends StatelessWidget {
  final double? height;
  final double? width;
  final double defaultSize;
  final BoxFit fit;
  final BorderRadius? borderRadius; // تم تغييرها لتكون Nullable
  final BoxShape shape;
  final double shadowIntensity;
  final List<BoxShadow>? shadows;   // تم تغييرها لتكون Nullable

  const BaseLogo({
    super.key,
    this.height,
    this.width,
    this.defaultSize = 120,
    this.fit = BoxFit.contain,
    this.borderRadius, // لا قيمة افتراضية هنا
    this.shape = BoxShape.rectangle,
    this.shadowIntensity = 0.3,
    this.shadows,      // لا قيمة افتراضية هنا
  });

  /// مسار الصورة (يجب تحديده في الكلاس الوارث)
  String get imagePath;

  @override
  Widget build(BuildContext context) {
    final effectiveHeight = height ?? defaultSize;
    final effectiveWidth = width ?? defaultSize;
    
    // تطبيق قيم نظام التصميم في حال لم يرسل الكلاس الابن قيم مخصصة
    final effectiveRadius = borderRadius ?? AppRadius.instance.button;
    final effectiveShadows = shadows ?? AppShadows.instance.card;

    final image = Image.asset(
      imagePath,
      fit: fit,
      width: effectiveWidth,
      height: effectiveHeight,
      errorBuilder: (context, error, stackTrace) => 
          const Icon(Icons.broken_image, color: Colors.grey),
    );

    final appliedShadows = effectiveShadows
        .map(
          (s) => s.copyWith(
            blurRadius: s.blurRadius * shadowIntensity,
            spreadRadius: s.spreadRadius * shadowIntensity,
            color: s.color.withValues(
              alpha: (s.color.a * shadowIntensity).clamp(0.0, 1.0),
            ),
          ),
        )
        .toList();

    return Container(
      height: effectiveHeight,
      width: effectiveWidth,
      decoration: BoxDecoration(
        shape: shape,
        // نستخدم effectiveRadius للتأكد من تطبيق القيمة دائماً
        borderRadius: shape == BoxShape.rectangle ? effectiveRadius : null,
        boxShadow: appliedShadows,
      ),
      child: shape == BoxShape.circle
          ? ClipOval(child: image)
          : ClipRRect(borderRadius: effectiveRadius, child: image),
    );
  }
}