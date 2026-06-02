// import 'package:flutter/material.dart';
// import 'package:finalproject/core/theme/app_gradients.dart';
// import 'package:finalproject/core/theme/app_shadows.dart';
// import 'package:finalproject/core/theme/app_spacing.dart';
// import 'package:finalproject/core/theme/text_styles.dart';
// import 'package:finalproject/shared/widgets/backgrounds/intro_background.dart';
// import 'package:finalproject/shared/widgets/buttons/app_button.dart';
// import 'package:finalproject/shared/widgets/cards/glass_card.dart';

// class OnboardingPageContent extends StatelessWidget {
//   final String imagePath;
//   final String title;
//   final String subtitle;
//   final String? buttonText;
//   final VoidCallback? onButtonPressed;

//   const OnboardingPageContent({
//     super.key,
//     required this.imagePath,
//     required this.title,
//     required this.subtitle,
//     this.buttonText,
//     this.onButtonPressed,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Positioned.fill(child: IntroBackground()),
//         Center(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
//             child: ConstrainedBox(
//               constraints: const BoxConstraints(maxWidth: 390),
//               child: PremiumGlassCard(
//                 child: _IntroGlassCardContent(
//                   imagePath: imagePath,
//                   title: title,
//                   subtitle: subtitle,
//                   buttonText: buttonText,
//                   onButtonPressed: onButtonPressed,
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _IntroGlassCardContent extends StatelessWidget {
//   final String imagePath;
//   final String title;
//   final String subtitle;
//   final String? buttonText;
//   final VoidCallback? onButtonPressed;

//   const _IntroGlassCardContent({
//     required this.imagePath,
//     required this.title,
//     required this.subtitle,
//     this.buttonText,
//     this.onButtonPressed,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final imageHeight = _imageHeight(context);
//     return Stack(
//       children: [
//         const Positioned.fill(child: GlassReflection()),
//         Padding(
//           padding: const EdgeInsets.fromLTRB(24, 31, 24, 24),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text(
//                 title,
//                 textAlign: TextAlign.center,
//                 style: AppTextStyles.instance.introTitle,
//               ),
//               const SizedBox(height: 13),
//               Text(
//                 subtitle,
//                 textAlign: TextAlign.center,
//                 style: AppTextStyles.instance.introSubtitle,
//               ),
//               AppSpacing.instance.verticalLG,
//               _SpineImage(imagePath: imagePath, height: imageHeight),
//               if (buttonText != null) ...[
//                 const SizedBox(height: 8),
//                 AppButton(
//                   text: buttonText!,
//                   size: AppButtonSize.large,
//                   height: 58,
//                   gradientOverride: AppGradients.buttonGradient,
//                   shadowOverride: AppShadows.instance.introButton,
//                   onTap: onButtonPressed,
//                 ),
//               ],
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   static double _imageHeight(BuildContext context) {
//     final screenHeight = MediaQuery.sizeOf(context).height;
//     return (screenHeight * 0.42).clamp(250.0, 390.0).toDouble();
//   }
// }

// class _SpineImage extends StatelessWidget {
//   final String imagePath;
//   final double height;

//   const _SpineImage({required this.imagePath, required this.height});

//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         final availableWidth = constraints.maxWidth;
//         final glowSize = (242.0).clamp(0.0, availableWidth);

//         return SizedBox(
//           height: height,
//           width: double.infinity,
//           child: Stack(
//             alignment: Alignment.center,
//             children: [
//               Container(
//                 width: glowSize,
//                 height: glowSize,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: AppGradients.introSpineGlow,
//                   boxShadow: AppShadows.instance.spineGlow,
//                 ),
//               ),
//               Image.asset(
//                 imagePath,
//                 width: availableWidth,
//                 height: height,
//                 fit: BoxFit.contain,
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }


