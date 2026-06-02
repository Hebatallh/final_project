// import 'package:flutter/material.dart';
// import '../../../core/theme/app_colors.dart';
// import '../../../core/theme/app_raduis.dart';
// import '../../../core/theme/app_shadows.dart';
// import '../../../core/theme/app_spacing.dart';

// /// ==========================================================
// /// App Card
// /// بطاقة موحدة تعتمد على نظام التصميم (Design System)
// /// ==========================================================
// class AppCard extends StatelessWidget {
//   const AppCard({
//     super.key,
//     required this.child,
//     this.padding,
//     this.borderRadius,
//     this.backgroundColor,
//     this.onTap,
//     this.gradient,
//     this.border,
//     this.boxShadow,
//     this.clipContent = true,
//   });

//   final Widget child;

//   final EdgeInsetsGeometry? padding;
//   final BorderRadius? borderRadius;

//   final Color? backgroundColor;
//   final VoidCallback? onTap;

//   final Gradient? gradient;
//   final Border? border;
//   final List<BoxShadow>? boxShadow;

//   final bool clipContent;

//   // ==========================================================
//   // Effective Values (System + Overrides)
//   // ==========================================================

//   BorderRadius get _borderRadius => borderRadius ?? AppRadius.instance.card;

//   EdgeInsetsGeometry get _padding => padding ?? AppSpacing.instance.cardPadding;

//   List<BoxShadow> get _shadows => boxShadow ?? AppShadows.instance.card;

//   Color get _backgroundColor =>
//       backgroundColor ??
//       (gradient == null ? AppColors.white : Colors.transparent);

//   // ==========================================================
//   // UI BUILD
//   // ==========================================================
//   @override
//   Widget build(BuildContext context) {
//     final card = Container(
//       width: double.infinity,
//       padding: _padding,
//       decoration: BoxDecoration(
//         color: gradient == null ? _backgroundColor : null,
//         gradient: gradient,
//         borderRadius: _borderRadius,
//         border: border,
//         boxShadow: _shadows,
//       ),
//       child: child,
//     );

//     final decoratedCard = clipContent
//         ? ClipRRect(borderRadius: _borderRadius, child: card)
//         : card;

//     if (onTap != null) {
//       return Material(
//         color: Colors.transparent,
//         child: InkWell(
//           borderRadius: _borderRadius,
//           onTap: onTap,
//           child: decoratedCard,
//         ),
//       );
//     }

//     return decoratedCard;
//   }
// }
