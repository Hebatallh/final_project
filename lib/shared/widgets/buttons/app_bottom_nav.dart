import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_gradients.dart';
import 'package:finalproject/core/theme/app_shadows.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_icon_styles.dart';
import 'package:finalproject/core/theme/app_spacing.dart';

class PrimaryButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;

  const PrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.isLoading = false,
  });

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> {
  bool _isPressed = false;
  bool _isHovered = false; // للحفاظ على الأنيميشن (اختياري)

  void _setPressed(bool value) {
    if (widget.isLoading) return;
    setState(() => _isPressed = value);
  }

  void _setHovered(bool value) {
    setState(() => _isHovered = value);
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _setHovered(true),
      onExit: (_) => _setHovered(false),
      child: GestureDetector(
        onTap: widget.isLoading ? null : widget.onPressed,
        onTapDown: (_) => _setPressed(true),
        onTapUp: (_) => _setPressed(false),
        onTapCancel: () => _setPressed(false),
        child: AnimatedScale(
          duration: const Duration(milliseconds: 140),
          curve: Curves.easeOutCubic,
          scale: _isPressed
              ? 0.96
              : (_isHovered ? 1.02 : 1.0), // تأثير التكبير عند الـ Hover
          child: Container(
            width: double.infinity,
            height: 56,
            decoration: BoxDecoration(
              gradient: AppGradients.brandGradient,
              borderRadius: AppRadius.mdRadius,
              boxShadow: AppShadows.primaryButton,
            ),
            child: ClipRRect(
              borderRadius: AppRadius.mdRadius,
              child: Stack(
                children: [
                  // طبقة الإضاءة الزجاجية العلوية
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColors.surface.withValues(alpha: 0.24),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),

                  // حزام اللمعة المشع الإضافي
                  Positioned(
                    top: -25,
                    left: -20,
                    right: -20,
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColors.surface.withValues(alpha: 0.18),
                            AppColors.surface.withValues(alpha: 0.03),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),

                  // المحتوى
                  Center(
                    child: widget.isLoading
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: AppColors.surface,
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                widget.text,
                                style: AppTextStyles.instance.button.copyWith(
                                  color: AppColors.surface,
                                  letterSpacing: 0.4,
                                ),
                              ),
                              if (widget.icon != null) ...[
                                AppSpacing.instance.horizontalSM,
                                AppIconStyle.instance.small(
                                  widget.icon!,
                                  color: AppColors.surface,
                                ),
                              ],
                            ],
                          ),
                  ),

                  // طبقة الـ Ripple
                  Positioned.fill(
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: widget.isLoading ? null : widget.onPressed,
                        splashColor: AppColors.surface.withValues(alpha: 0.12),
                        highlightColor: AppColors.surface.withValues(alpha: 0.06),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
