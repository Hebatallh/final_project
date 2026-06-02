// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:finalproject/core/theme/app_colors.dart';
// import 'package:finalproject/core/theme/app_gradients.dart';

// class GlassReflection extends StatelessWidget {
//   const GlassReflection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         DecoratedBox(
//           decoration: BoxDecoration(
//             gradient: AppGradients.introGlassReflectionGradient,
//           ),
//           child: const SizedBox.expand(),
//         ),
//         Align(
//           alignment: Alignment.topCenter,
//           child: Container(
//             height: 130,
//             decoration: BoxDecoration(
//               gradient: AppGradients.introGlassReflectionTop,
//             ),
//           ),
//         ),
//         Positioned(
//           top: 16,
//           left: 18,
//           right: 18,
//           child: Container(
//             height: 1,
//             decoration: BoxDecoration(
//               gradient: AppGradients.introGlassShimmer,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class IntroBackground extends StatelessWidget {
//   const IntroBackground({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         const DecoratedBox(
//           decoration: BoxDecoration(
//             gradient: AppGradients.introBackgroundSweep,
//           ),
//           child: SizedBox.expand(),
//         ),
//         ImageFiltered(
//           imageFilter: ImageFilter.blur(sigmaX: 48, sigmaY: 48),
//           child: const Stack(
//             children: [
//               GradientLight(
//                 alignment: Alignment(-0.9, -0.72),
//                 size: 270,
//                 color: AppColors.introGlowPink,
//               ),
//               GradientLight(
//                 alignment: Alignment(0.88, -0.46),
//                 size: 310,
//                 color: AppColors.introGlowOrange,
//               ),
//               GradientLight(
//                 alignment: Alignment(-0.55, 0.42),
//                 size: 330,
//                 color: AppColors.introGlowPurple,
//               ),
//               GradientLight(
//                 alignment: Alignment(0.8, 0.74),
//                 size: 320,
//                 color: AppColors.introGlowCyan,
//               ),
//             ],
//           ),
//         ),
//         DecoratedBox(
//           decoration: BoxDecoration(
//             gradient: AppGradients.introBackgroundOverlay,
//           ),
//           child: const SizedBox.expand(),
//         ),
//       ],
//     );
//   }
// }

// class GradientLight extends StatelessWidget {
//   const GradientLight({
//     super.key,
//     required this.alignment,
//     required this.size,
//     required this.color,
//   });

//   final Alignment alignment;
//   final double size;
//   final Color color;

//   @override
//   Widget build(BuildContext context) {
//     return Align(
//       alignment: alignment,
//       child: Container(
//         width: size,
//         height: size,
//         decoration: BoxDecoration(shape: BoxShape.circle, color: color),
//       ),
//     );
//   }
// }
