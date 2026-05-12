import 'package:flutter/material.dart';
import 'base/base_logo.dart';
import 'package:finalproject/core/theme/app_shadows.dart';

class AuthLogo extends BaseLogo {
  // تسمح بتغيير الحجم عند الاستدعاء، مع وجود حجم افتراضي
  const AuthLogo({super.key, super.height = 130, super.width = 130});

  @override
  String get imagePath => "assets/images/sticker.png";

  @override
  BorderRadius get borderRadius => BorderRadius.circular(30);

  @override
  List<BoxShadow>? get shadows => AppShadows.buttonGlow;
}
