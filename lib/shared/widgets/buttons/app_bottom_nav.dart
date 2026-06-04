//  import 'package:flutter/material.dart';

// import '../../../core/theme/app_colors.dart';
// import '../../../core/theme/text_styles.dart';

// class PrimaryButton extends StatefulWidget {
//   final String text;
//   final VoidCallback? onPressed;
//   final bool isLoading;
//   final IconData? trailingIcon;

//   const PrimaryButton({
//     super.key,
//     required this.text,
//     this.onPressed,
//     this.isLoading = false,
//     this.trailingIcon,
//   });

//   const PrimaryButton.intro({
//     super.key,
//     required this.text,
//     required this.onPressed,
//     this.trailingIcon,
//   }) : isLoading = false;

//   const PrimaryButton.auth({
//     super.key,
//     required this.text,
//     required this.onPressed,
//     required this.isLoading,
//     this.trailingIcon,
//   });

//   @override
//   State<PrimaryButton> createState() => _PrimaryButtonState();
// }

// class _PrimaryButtonState extends State<PrimaryButton>
//     with SingleTickerProviderStateMixin {
//   late final AnimationController _controller;

//   late final Animation<double> _scaleAnimation;
//   late final Animation<double> _glowAnimation;
//   late final Animation<double> _gradientAnimation;

//   bool get _isDisabled =>
//       widget.onPressed == null || widget.isLoading;

//   @override
//   void initState() {
//     super.initState();

//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 280),
//     );

//     _scaleAnimation = Tween<double>(
//       begin: 1,
//       end: 0.97,
//     ).animate(
//       CurvedAnimation(
//         parent: _controller,
//         curve: Curves.easeOutCubic,
//       ),
//     );

//     _glowAnimation = Tween<double>(
//       begin: 12,
//       end: 24,
//     ).animate(
//       CurvedAnimation(
//         parent: _controller,
//         curve: Curves.easeOut,
//       ),
//     );

//     _gradientAnimation = Tween<double>(
//       begin: -1,
//       end: 1,
//     ).animate(
//       CurvedAnimation(
//         parent: _controller,
//         curve: Curves.easeInOut,
//       ),
//     );
//   }

//   Future<void> _handleTap() async {
//     if (_isDisabled) return;

//     await _controller.forward();

//     if (mounted) {
//       widget.onPressed?.call();
//     }

//     await _controller.reverse();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isDisabled = _isDisabled;

//     return SizedBox(
//       width: double.infinity,
//       height: 56,
//       child: AnimatedBuilder(
//         animation: _controller,
//         builder: (context, child) {
//           final textGradient = LinearGradient(
//             begin: Alignment(_gradientAnimation.value, 0),
//             end: Alignment(_gradientAnimation.value + 2, 0),
//             colors: const [
//               Color(0xFFFFFFFF),
//               Color(0xFFE3F2FD),
//               Color(0xFFFFFFFF),
//             ],
//           );

//           return Transform.scale(
//             scale: _scaleAnimation.value,
//             child: DecoratedBox(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(28),
//                 border: Border.all(
//                   color: Colors.white.withValues(alpha: 
//                     isDisabled ? 0.08 : 0.18,
//                   ),
//                 ),
//                 gradient: LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                   colors: isDisabled
//                       ? const [
//                           Color(0xFF90A4AE),
//                           Color(0xFF78909C),
//                         ]
//                       : const [
//                           Color(0xFF42A5F5),
//                           Color(0xFF1E88E5),
//                           Color(0xFF1565C0),
//                         ],
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: isDisabled
//                         ? Colors.transparent
//                         : AppColors.primaryBlue.withValues(alpha: 
//                             0.35,
//                           ),
//                     blurRadius: _glowAnimation.value,
//                     spreadRadius: 1,
//                     offset: const Offset(0, 8),
//  ),
//                 ],
//               ),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(28),
//                 child: Stack(
//                   children: [
//                     Positioned.fill(
//                       child: DecoratedBox(
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             begin: Alignment.topCenter,
//                             end: Alignment.bottomCenter,
//                             colors: [
//                               Colors.white.withValues(alpha: 0.20),
//                               Colors.transparent,
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),

//                     Center(
//                       child: widget.isLoading
//                           ? const SizedBox(
//                               width: 22,
//                               height: 22,
//                               child: CircularProgressIndicator(
//                                 strokeWidth: 2.5,
//                                 color: Colors.white,
//                               ),
//                             )
//                           : Row(
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 ShaderMask(
//                                   shaderCallback: (bounds) {
//                                     return textGradient
//                                         .createShader(bounds);
//                                   },
//                                   blendMode: BlendMode.srcATop,
//                                   child: Text(
//                                     widget.text,
//                                     style: AppTextStyles
//                                         .instance
//                                         .labelLarge
//                                         .copyWith(
//                                           fontSize: 17,
//                                           fontWeight:
//                                               FontWeight.w700,
//                                           letterSpacing: 0.4,
//                                           color: Colors.white,
//                                         ),
//                                   ),
//                                 ),

//                                 if (widget.trailingIcon != null)
//                                   Padding(
//                                     padding:
//                                         const EdgeInsets.only(
//                                       left: 8,
//                                     ),
//                                     child: Icon(
//                                       widget.trailingIcon,
//                                       color: Colors.white,
//                                       size: 18,
//                                     ),
//                                   ),
//                               ],
//                             ),
//                     ),

//                     Positioned.fill(
//                       child: Material(
//                         color: Colors.transparent,
//                         child: InkWell(
//                           onTap: isDisabled
//                               ? null
//                               : _handleTap,
//                           borderRadius:
//                               BorderRadius.circular(28),
//                           splashColor:
//                               Colors.white.withValues(alpha: 0.10),
//                           highlightColor:
//                               Colors.white.withValues(alpha: 0.05),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_gradients.dart';
import 'package:finalproject/core/theme/app_shadows.dart';
import 'package:finalproject/core/theme/app_raduis.dart'; // تم تصحيح مسمى الملف لـ radius
import 'package:finalproject/core/theme/text_styles.dart'; // تم تصحيح مسمى الملف لـ app_text_styles
import 'package:finalproject/core/theme/app_icon_styles.dart';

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

  void _setPressed(bool value) {
    if (widget.isLoading) return;
    setState(() => _isPressed = value);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      duration: const Duration(milliseconds: 140), // سرعة ارتداد ناعمة ومحاكية للأصل
      curve: Curves.easeOutCubic,
      scale: _isPressed ? 0.96 : 1.0, // تأثير انكماش وضغط تفاعلي ممتاز
      child: Container(
        width: double.infinity,
        height: 56, // الارتفاع القياسي الدقيق
        decoration: BoxDecoration(
          gradient: AppGradients.brandGradient, // الحفاظ الكامل على ألوان هويتك الأصيلة
          borderRadius: AppRadius.mdRadius, // انحناء 16 مظهر ناعم وحيوي
          boxShadow: AppShadows.primaryButton, // الوهج والظل السفلي المشع
        ),
        child: ClipRRect(
          borderRadius: AppRadius.mdRadius, // قص الطبقات الداخلية لمنع تسرب اللمعة خارج الزاوية
          child: Stack(
            children: [
              // 🌟 الطبقة 1: الإضاءة الزجاجية العلوية (Glass Highlight) ليعطي مظهر الـ 3D
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.white.withValues(alpha: 0.24), // تدرج أبيض ناعم يعكس الضوء علوياً
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              // ⚡ الطبقة 2: حزام اللمعة المشع الإضافي في الحافة العلوية (Inner Glow Strike)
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
                        Colors.white.withValues(alpha: 0.18),
                        Colors.white.withValues(alpha: 0.03),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              // 🎯 الطبقة 3: نصوص محتوى الزر الرئيسي والأيقونة المصاحبة
              Center(
                child: widget.isLoading
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            widget.text,
                            style: AppTextStyles.instance.button.copyWith(
                              color: Colors.white,
                              letterSpacing: 0.4,
 ),
                          ),
                          if (widget.icon != null) ...[
                            const SizedBox(width: 8), // المسافة البينية العيارية للسهم
                            AppIconStyle.instance.small(
                              widget.icon!,
                              color: Colors.white,
                            ),
                          ],
                        ],
                      ),
              ),

              // 🌊 الطبقة 4: تأثير الـ Ripple والضغط التفاعلي فوق كل الطبقات بذكاء
              Positioned.fill(
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: widget.isLoading ? null : widget.onPressed,
                    onTapDown: (_) => _setPressed(true),
                    onTapUp: (_) => _setPressed(false),
                    onTapCancel: () => _setPressed(false),
                    splashColor: Colors.white.withValues(alpha: 0.12),
                    highlightColor: Colors.white.withValues(alpha: 0.06),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}