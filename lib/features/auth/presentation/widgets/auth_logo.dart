import 'package:flutter/material.dart';
import 'base/base_logo.dart';

class AuthLogo extends BaseLogo {
  const AuthLogo({
    super.key,
    super.height,
    super.width,
    super.defaultSize,
    super.fit,
    super.borderRadius,
    super.shape = BoxShape.circle,
    super.shadowIntensity = 1,
    super.shadows,
  });

  @override
  String get imagePath => "assets/images/sticker.webp";
}
