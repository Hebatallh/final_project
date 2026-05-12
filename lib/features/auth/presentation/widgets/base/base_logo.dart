import 'package:flutter/material.dart';

abstract class BaseLogo extends StatelessWidget {
  static const double defaultSize = 120;
  final double? height; // جعلناها اختيارية لتسمح بمرونة أكبر
  final double? width;

  const BaseLogo({super.key, this.height, this.width});

  String get imagePath;

  // قيم افتراضية يمكن تغييرها في الكلاسات الوارثة
  BoxFit get fit => BoxFit.contain;
  BorderRadius get borderRadius => BorderRadius.zero;
  List<BoxShadow>? get shadows => null;

  @override
  Widget build(BuildContext context) {
    return Container(
      height:
          height ?? defaultSize, // استخدام القيمة الممررة أو القيمة الافتراضية
      width: width ?? defaultSize,
      decoration: BoxDecoration(borderRadius: borderRadius, boxShadow: shadows),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: Image.asset(imagePath, fit: fit),
      ),
    );
  }
}
