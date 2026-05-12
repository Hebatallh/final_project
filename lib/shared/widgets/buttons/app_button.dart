import 'package:flutter/material.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_colors.dart';

class AppButton extends StatefulWidget {
  final String text;
  final VoidCallback? onTap;

  final double? width;
  final double height;

  final bool isLoading;
  final bool isDisabled;
  final IconData? icon;
  final bool iconBefore;

  const AppButton({
    super.key,
    required this.text,
    this.onTap,
    this.width,
    this.height = 55,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.iconBefore = false,
  });

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Alignment> _shineAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _shineAnimation = Tween<Alignment>(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _play() {
    _controller.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final isClickable = !widget.isDisabled && !widget.isLoading;

    return GestureDetector(
      onTapDown: (_) => _play(),
      onTap: isClickable ? widget.onTap : null,

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: widget.width ?? double.infinity,
        height: widget.height,
        decoration: BoxDecoration(
          // تأكد أن AppGradients.buttonGradient معرف بشكل صحيح كـ LinearGradient
          gradient: const LinearGradient(
            colors: [
              AppColors.buttonGradientStart,
              AppColors.buttonGradientEnd,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: AppShadows.buttonGlow.first.color,
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          // نضع الكليب هنا لضمان أن اللمعان لا يخرج عن حدود الزر
          borderRadius: BorderRadius.circular(30),
          child: Stack(
            children: [
              // 1. المحتوى (النص والأيقونة)
              Center(
                child: widget.isLoading
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(3, (index) {
                          return TweenAnimationBuilder<double>(
                            duration: Duration(
                              milliseconds: 300 + (index * 200),
                            ),
                            tween: Tween(begin: 0, end: 1),
                            curve: Curves.easeInOut,
                            builder: (context, value, child) {
                              return Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 3,
                                ),
                                height: 8,
                                width: 8,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(
                                    alpha: 0.5 + (value * 0.5),
                                  ),
                                  shape: BoxShape.circle,
                                ),
                              );
                            },
                          );
                        }),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // --- 1. الأيقونة قبل النص (تظهر فقط إذا كان iconBefore = true) ---
                          if (widget.icon != null && widget.iconBefore) ...[
                            Icon(widget.icon, color: Colors.white, size: 20),
                            const SizedBox(width: 8),
                          ],

                          // --- 2. النص الأساسي للزر ---
                          Text(
                            widget.text,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          // --- 3. الأيقونة بعد النص (تظهر فقط إذا كان iconBefore = false) ---
                          if (widget.icon != null && !widget.iconBefore) ...[
                            const SizedBox(width: 8),
                            Icon(widget.icon, color: Colors.white, size: 20),
                          ],
                        ],
                      ),
              ),

              // 2. طبقة اللمعان (Shine) - تم تعديلها لتكون "فوق" المحتوى لكن شفافة جداً
              AnimatedBuilder(
                animation: _shineAnimation,
                builder: (context, _) {
                  return Positioned.fill(
                    child: FractionalTranslation(
                      translation: Offset(
                        _controller.value * 2 - 1,
                        0,
                      ), // تحريك اللمعان من اليسار لليمين
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.white.withValues(alpha: 0.0),
                              Colors.white.withValues(
                                alpha: 0.2,
                              ), // لمعان أبيض خفيف عابر
                              Colors.white.withValues(alpha: 0.0),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
