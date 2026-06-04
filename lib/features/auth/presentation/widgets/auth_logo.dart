// // import 'package:flutter/material.dart';
// // import 'base/base_logo.dart';

// // class AuthLogo extends BaseLogo {
// //   const AuthLogo({
// //     super.key,
// //     super.height,
// //     super.width,
// //     super.defaultSize,
// //     super.fit,
// //     super.borderRadius,
// //     super.shape = BoxShape.circle,
// //     super.shadowIntensity = 1,
// //     super.shadows,
// //   });

// //   @override
// //   String get imagePath => "assets/images/sticker.webp";
// // }
// import 'package:flutter/material.dart';
// import 'package:material_symbols_icons/material_symbols_icons.dart';

// import 'package:finalproject/core/theme/app_colors.dart';
// import 'package:finalproject/core/theme/app_gradients.dart';
// import 'package:finalproject/core/theme/app_raduis.dart';
// import 'package:finalproject/core/theme/app_shadows.dart';
// import 'package:finalproject/core/theme/app_animations.dart';

// class AuthLogo extends StatelessWidget {
//   final IconData icon;
//   final double size;

//   const AuthLogo({
//     super.key,
//     this.icon = Symbols.plug_connect_rounded,
//     this.size = 85,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return AppAnimations.scaleIn(
//       Stack(
//         alignment: Alignment.center,
//         children: [
//           Container(
//             width: size + 45,
//             height: size + 45,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: AppColors.primary.withValues(alpha: 0.08),
//             ),
//           ),

//           Container(
//             width: size,
//             height: size,
//             decoration: BoxDecoration(
//               gradient: AppGradients.brandGradient,
//               borderRadius: AppRadius.lgRadius,
//               boxShadow: AppShadows.brandGlow,
//             ),
//             child: Center(
//               child: Icon(icon, size: size * 0.47, color: Colors.white),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

// استدعاء ملفات الـ Design Tokens المركزية المعتمدة في مشروعكِ
import 'package:finalproject/core/theme/app_gradients.dart';
import 'package:finalproject/core/theme/app_shadows.dart';
import 'package:finalproject/core/theme/app_raduis.dart'; // تم تصحيح مسمى الملف لـ radius ليتوافق مع كودك
import 'package:finalproject/core/theme/app_icon_styles.dart'; 

// استدعاء نظام الأنيميشن المركزي الموحد
import 'package:finalproject/core/theme/app_animations.dart';

class AuthLogo extends StatelessWidget {
  final double size;
  final IconData? icon; 

  const AuthLogo({
    super.key,
    this.size = 135, 
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return AppAnimations.logoAnimation(
      beginSlide: 0.6,   
      beginRotate: -0.3, 
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppGradients.brandGradient.colors.first.withValues(alpha: 0.08),
            ),
          ),

          Container(
            width: size * 0.65, 
            height: size * 0.65,
            decoration: BoxDecoration(
              gradient: AppGradients.brandGradient,
              borderRadius: AppRadius.fullRadius, // استخدام مقاس انحناء الزوايا الكبير 24 بكسل للشعار الأصلي
              boxShadow: AppShadows.primaryButton, // استدعاء ظل الوهج والطفو المركزي المعتمد للهوية
            ),
            child: Center(
              // تطبيق الـ OOP واستدعاء ستايل الأيقونات بحجم موحد (40 بكسل باللون الأبيض الصافي)
              child: AppIconStyle.instance.large(
                icon ?? Symbols.plug_connect_rounded, // استخدام الأيقونة الطبية الذكية المعتمدة للهوية البصرية
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}