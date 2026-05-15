import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_raduis.dart';

/// ==========================================================
/// Base Logo
/// قالب أساسي لعرض شعارات التطبيق (صور) مع إطار مرن.
/// يُورث منه لعمل شعارات مخصصة مع الالتزام بنظام التصميم.
/// ==========================================================
abstract class BaseLogo extends StatelessWidget {
  final double? height;
  final double? width;

  const BaseLogo({super.key, this.height, this.width});

  /// الحجم الافتراضي للشعار (يمكن تجاوزه)
  double get defaultSize => 120;

  /// مسار الصورة (يجب تحديده في الكلاس الوارث)
  String get imagePath;

  /// طريقة ملء الصورة داخل الإطار
  BoxFit get fit => BoxFit.contain;

  /// استدارة الحواف (الافتراضي بدون استدارة)
  BorderRadius get borderRadius => BorderRadius.zero;

  /// شكل إطار الشعار والظل
  BoxShape get shape => BoxShape.rectangle;

  double get shadowIntensity => 0.3;

  /// قائمة الظلال (الافتراضي بدون ظلال)
  List<BoxShadow>? get shadows => null;

  @override
  Widget build(BuildContext context) {
    final effectiveHeight = height ?? defaultSize;
    final effectiveWidth = width ?? defaultSize;
    final image = Image.asset(
      imagePath,
      fit: fit,
      width: effectiveWidth,
      height: effectiveHeight,
    );
    final appliedShadows = shadows
        ?.map(
          (s) => s.copyWith(
            blurRadius: s.blurRadius * shadowIntensity,
            spreadRadius: s.spreadRadius * shadowIntensity,
            color: s.color.withOpacity(
              (s.color.opacity * shadowIntensity).clamp(0.0, 1.0),
            ),
          ),
        )
        .toList();

    return Container(
      height: effectiveHeight,
      width: effectiveWidth,
      decoration: BoxDecoration(
        shape: shape,
        borderRadius: shape == BoxShape.rectangle ? borderRadius : null,
        boxShadow: appliedShadows,
      ),
      child: shape == BoxShape.circle
          ? ClipOval(child: image)
          : ClipRRect(borderRadius: borderRadius, child: image),
    );
  }
}
