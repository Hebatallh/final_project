import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_raduis.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(20, 30, 20, 20),
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.card),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: AppColors.mildBlue.withValues(alpha: 0.2),

            borderRadius: BorderRadius.circular(AppRadius.card),

            border: Border.all(
              color: Colors.white.withValues(alpha: 0.15),
              width: 1.2,
            ),

            boxShadow: [
              BoxShadow(
                color: AppColors.spineGlow.withValues(alpha: 0.08),
                blurRadius: 40,
                spreadRadius: 2,
                offset: const Offset(0, 10),
              ),

              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 60,
                spreadRadius: -5,
                offset: const Offset(0, 20),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}
