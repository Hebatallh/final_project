// import 'dart:ui';

<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
=======
// import 'package:flutter/material.dart';
// import 'package:finalproject/core/theme/app_colors.dart';
// import 'package:finalproject/core/theme/app_raduis.dart';
// import 'package:finalproject/core/theme/app_spacing.dart';
>>>>>>> 60a7718fa0038509f62c28d28b2dd76b13afb4f6

// /// ==========================================================
// /// Glass Card
// /// Soft medical glassmorphism card
// /// ==========================================================
// class GlassCard extends StatelessWidget {
//   const GlassCard({
//     super.key,
//     required this.child,
//     this.padding,
//     this.borderRadius,
//     this.backgroundColor,
//     this.borderColor,
//     this.borderWidth,
//     this.blurSigmaX = 18,
//     this.blurSigmaY = 18,
//     this.boxShadow,
//     this.enableBackdropFilter = true,
//   });

//   final Widget child;

//   final EdgeInsetsGeometry? padding;
//   final BorderRadius? borderRadius;

//   final Color? backgroundColor;
//   final Color? borderColor;

//   final double? borderWidth;

//   final double blurSigmaX;
//   final double blurSigmaY;

//   final List<BoxShadow>? boxShadow;

//   final bool enableBackdropFilter;

//   BorderRadius get _borderRadius =>
//       borderRadius ?? AppRadius.instance.card;

//   EdgeInsetsGeometry get _padding =>
//       padding ??
//       const EdgeInsets.symmetric(
//         horizontal: 22,
//         vertical: 24,
//       );

//   Color get _backgroundColor =>
//       backgroundColor ??
//       AppColors.glassDefaultBg.withValues(alpha : 0.72);

//   Border get _border {
//     return Border.all(
//       color:
//           borderColor ??
//           Colors.white.withOpacity(0.35),
//       width: borderWidth ?? 1,
//     );
//   }

//   List<BoxShadow> get _shadows =>
//       boxShadow ??
//       [
//         BoxShadow(
//           color: Colors.black.withOpacity(0.04),
//           blurRadius: 30,
//           spreadRadius: -4,
//           offset: const Offset(0, 10),
//         ),
//       ];

//   @override
//   Widget build(BuildContext context) {
//     Widget card = Container(
//       padding: _padding,
//       decoration: BoxDecoration(
//         color: _backgroundColor,
//         borderRadius: _borderRadius,
//         border: _border,
//         boxShadow: _shadows,
//       ),
//       child: child,
//     );

//     if (enableBackdropFilter) {
//       card = ClipRRect(
//         borderRadius: _borderRadius,
//         child: BackdropFilter(
//           filter: ImageFilter.blur(
//             sigmaX: blurSigmaX,
//             sigmaY: blurSigmaY,
//           ),
//           child: card,
//         ),
//       );
//     }

//     return card;
//   }
// }

// /// ==========================================================
// /// Premium Glass Card
// /// ==========================================================
// class PremiumGlassCard extends GlassCard {
//   PremiumGlassCard({
//     super.key,
//     required super.child,
//   }) : super(
//          blurSigmaX: 24,
//          blurSigmaY: 24,
//          backgroundColor:
//              AppColors.glassDefaultBg.withValues(alpha : 0.78),
//          borderColor:
//              Colors.white.withOpacity(0.42),
//          borderWidth: 1,
//          borderRadius: BorderRadius.circular(34),
//        );
// }