//  import 'package:flutter/material.dart';
// import '../../../core/theme/app_colors.dart';
// import '../../../core/theme/app_gradients.dart';
// import '../../../core/theme/app_icon_styles.dart';
// import '../../../core/theme/app_raduis.dart';
// import '../../../core/theme/app_shadows.dart';
// import '../../../core/theme/app_spacing.dart';
// import '../../../core/theme/text_styles.dart';

// /// ==========================================================
// /// Button Size Variants
// /// ==========================================================
// enum AppButtonSize {
//   small,
//   medium,
//   large,
// }

// /// ==========================================================
// /// App Button Tokens (عقد الزر الموحد)
// /// ==========================================================
// // abstract class AppButtonTokens {
// //   double? get width;
// //   double get height;
// //   bool get isLoading;
// //   bool get isDisabled;
// //   IconData? get icon;
// //   bool get iconBefore;
// //   VoidCallback? get onTap;
// //   String get text;
// //   LinearGradient? get gradient;
// //   List<BoxShadow>? get boxShadow;
// //   BorderRadius get borderRadius;
// //   TextStyle? get textStyle;
// //   double get iconSize;
// // }

// /// ==========================================================
// /// App Button
// /// زر رئيسي بتدرج، ظلال نيون، تأثير لمعان، ودعم الأحجام
// /// ==========================================================
// class AppButton extends StatefulWidget {

//   final String text;
//   final VoidCallback? onTap;
//   final double? width;
//   final double? height ;
//   final bool isLoading;
//   final bool isDisabled;
//   final IconData? icon;
//   final bool iconBefore;

//   final AppButtonSize size;
//   final LinearGradient? gradientOverride;
//   final List<BoxShadow>? shadowOverride;

//   const AppButton({
//     super.key,
//     required this.text,
//     this.onTap,
//     this.width,
//     this.height,
//     this.size = AppButtonSize.medium,
//     this.isLoading = false,
//     this.isDisabled = false,
//     this.icon,
//     this.iconBefore = false,
//     this.gradientOverride,
//     this.shadowOverride,
//   });

//   @override
//   State<AppButton> createState() => _AppButtonState();
// }

// class _AppButtonState extends State<AppButton>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _shineController;

//   @override
//   void initState() {
//     super.initState();
//     _shineController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 650),
//     );
//   }

//   @override
//   void dispose() {
//     _shineController.dispose();
//     super.dispose();
//   }

//   bool get _isInteractive =>
//       !widget.isDisabled && !widget.isLoading && widget.onTap != null;

//   double get _effectiveHeight {
//     if (widget.height != null) return widget.height!;
//     switch (widget.size) {
//       case AppButtonSize.small:
//         return 46;
//       case AppButtonSize.medium:
//         return 55; // يتوافق مع القيمة الافتراضية الأصلية
//       case AppButtonSize.large:
//         return 64;
//     }
//   }


//   double get height => _effectiveHeight;


//   LinearGradient? get gradient {
//     if (!_isInteractive) {
//       return const LinearGradient(
//         colors: [AppColors.mediumGray, AppColors.border],
//       );
//     }
//     return widget.gradientOverride ?? AppGradients.buttonGradient;
//   }


//   List<BoxShadow>? get boxShadow {
//     if (!_isInteractive) return [];
//     return widget.shadowOverride ?? AppShadows.instance.buttonGlow;
//   }

 
//   BorderRadius get borderRadius => AppRadius.instance.button;


//   TextStyle? get textStyle => AppTextStyles.instance.labelLarge.copyWith(
//         color: AppColors.white,
//         fontWeight: FontWeight.w700,
//       );

//   double get iconSize => AppIconStyles.instance.active;

//   void _triggerShine() {
//     _shineController.forward(from: 0);
//   }


//   @override
//   Widget build(BuildContext context) {
//     return AnimatedOpacity(
//       duration: const Duration(milliseconds: 200),
//       opacity: _isInteractive ? 1.0 : 0.7,
//       child: GestureDetector(
//          onTapDown: _isInteractive ? (_) => _triggerShine() : null,
//         onTap: _isInteractive ? widget.onTap : null,
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 250),
//           curve: Curves.easeOut,
//           width: widget.width ?? double.infinity,
//           height: _effectiveHeight,
//           decoration: BoxDecoration(
//             gradient: gradient,
//             borderRadius: borderRadius,
//             boxShadow: boxShadow,
//           ),
//           child: ClipRRect(
//             borderRadius: borderRadius,
//             child: Stack(
//               children: [
//                 Center(
//                   child: widget.isLoading ? _buildLoader() : _buildContent(),
//                 ),
//                 _buildShineEffect(),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildContent() {
//     final iconWidget = widget.icon != null
//         ? Icon(widget.icon, color: AppColors.white, size: iconSize)
//         : null;

//     final textWidget = Text(widget.text, style: textStyle);

//     final gap = AppSpacing.instance.horizontalSM;

//     final children = <Widget>[];
//     if (iconWidget != null && widget.iconBefore) {
//       children.addAll([iconWidget, gap]);
//     }
//     children.add(textWidget);
//     if (iconWidget != null && !widget.iconBefore) {
//       children.addAll([gap, iconWidget]);
//     }

//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: children,
//     );
//   }

//   Widget _buildLoader() {
//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: List.generate(
//         3,
//         (index) => TweenAnimationBuilder<double>(
//           duration: Duration(milliseconds: 300 + (index * 180)),
//           tween: Tween(begin: 0.3, end: 1.0),
//           curve: Curves.easeInOut,
//           builder: (context, value, _) => Container(
//             margin: const EdgeInsets.symmetric(horizontal: 4),
//             width: 10,
//             height: 10,
//             decoration: BoxDecoration(
//               color: AppColors.white.withValues(alpha: value),
//               shape: BoxShape.circle,
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildShineEffect() {
//     return AnimatedBuilder(
//       animation: _shineController,
//       builder: (context, _) {
//         if (_shineController.value < 0.01) {
//           return const SizedBox.shrink();
//         }

//         return Positioned.fill(
//           child: IgnorePointer(
//             child: Container(
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment(-1 + _shineController.value * 2, 0),
//                   end: Alignment(1 + _shineController.value * 2, 0),
//                   colors: [
//                     Colors.transparent,
//                     Colors.white.withValues(alpha: 0.14),
//                     Colors.transparent,
//                   ],
//                   stops: const [0.35, 0.5, 0.65],
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }