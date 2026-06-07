import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';

class AnimatedStatCard extends StatefulWidget {
  final String title;
  final int value;
  final int? delta;
  final bool isUpdated;
  final String? formattedValue;
  final Color baseColor;
  final IconData icon;

  const AnimatedStatCard({
    super.key,
    required this.title,
    required this.value,
    this.formattedValue,
    this.delta,
    required this.isUpdated,
    required this.baseColor,
    required this.icon,
  });

  @override
  State<AnimatedStatCard> createState() => _AnimatedStatCardState();
}

class _AnimatedStatCardState extends State<AnimatedStatCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;
  late Animation<double> _glow;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _scale = Tween(begin: 1.0, end: 1.04).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _glow = Tween(begin: 0.0, end: 0.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _triggerAnimationIfNeeded();
  }

  @override
  void didUpdateWidget(covariant AnimatedStatCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isUpdated && widget.value != oldWidget.value) {
      _controller.forward(from: 0).then((_) => _controller.reverse());
    }
  }

  void _triggerAnimationIfNeeded() {
    if (widget.isUpdated) {
      _controller.forward().then((_) => _controller.reverse());
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// دلتا موجب → سهم لأعلى أخضر، سالب → سهم لأسفل أحمر
  Widget _buildDeltaBadge(int delta) {
    final isPositive = delta > 0;
    final color = isPositive ? const Color(0xFF26A69A) : const Color(0xFFEF5350);
    final arrow = isPositive ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded;
    final label = isPositive ? '+${delta.abs()}%' : '-${delta.abs()}%';

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(arrow, size: 11, color: color),
        const SizedBox(width: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: _scale.value,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
                if (widget.isUpdated)
                  BoxShadow(
                    color: widget.baseColor.withOpacity(_glow.value * 0.4),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // ─── أيقونة ونقطة تحديث ──────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: widget.baseColor.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(widget.icon, color: widget.baseColor, size: 20),
                    ),
                    AnimatedOpacity(
                      opacity: widget.isUpdated ? 1 : 0,
                      duration: const Duration(milliseconds: 300),
                      child: Container(
                        width: 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: widget.baseColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // ─── القيمة الرئيسية ──────────────────────
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  transitionBuilder: (child, animation) {
                    return SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.2),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    );
                  },
                  child: Text(
                    widget.formattedValue ?? widget.value.toString(),
                    key: ValueKey(widget.formattedValue ?? widget.value),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1A2E),
                      letterSpacing: -0.5,
                    ),
                  ),
                ),

                const SizedBox(height: 6),

                // ─── العنوان والدلتا ──────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        widget.title,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                          fontWeight: FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (widget.delta != null && widget.delta != 0) ...[
                      AppSpacing.instance.horizontalXS,
                      _buildDeltaBadge(widget.delta!),
                    ],
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}