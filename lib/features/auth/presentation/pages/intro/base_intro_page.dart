import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

class BaseIntroPageWidget extends StatelessWidget {
  final String title;
  final String description;
  final String label;
  final IconData icon;
  final LinearGradient gradient;
  final Color backgroundColor;

  const BaseIntroPageWidget({
    super.key,
    required this.title,
    required this.description,
    required this.label,
    required this.icon,
    required this.gradient,
    required this.backgroundColor,
  });

  Widget _buildGlow() {
    return Container(
      width: 180,
      height: 180,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: gradient.colors.first.withValues(alpha: 0.08),
      ),
    )
        .animate(onPlay: (controller) => controller.repeat(reverse: true))
        .scale(
          begin: const Offset(0.95, 0.95),
          end: const Offset(1.12, 1.12),
          duration: const Duration(milliseconds: 3500),
          curve: Curves.easeInOut,
        );
  }

  Widget _buildSparkle({
    required double top,
    required double left,
    required double size,
    required Color color,
    required Duration delay,
  }) {
    return Positioned(
      top: top,
      left: left,
      child: Icon(Symbols.auto_awesome, fill: 1, size: size, color: color)
          .animate(onPlay: (controller) => controller.repeat())
          .slideY(
            begin: -8,
            end: 8,
            duration: const Duration(milliseconds: 2200),
            curve: Curves.easeInOut,
            delay: delay,
          )
          .then()
          .slideY(
            begin: 8,
            end: -8,
            duration: const Duration(milliseconds: 2200),
            curve: Curves.easeInOut,
          ),
    );
  }

Widget _buildCentralIcon() {
  return Container(
    width: 130,
    height: 130,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: gradient,
      // قمنا بحذف الـ boxShadow تماماً من هنا لأنه هو مصدر "المربع"
    ),
    child: Center(
      child: Icon(
        icon,
        size: 64,
        color: Colors.white,
      ),
    ),
  )
  .animate()
  .slideY(
    begin: 0.6,
    end: 0,
    duration: const Duration(milliseconds: 850),
    curve: Curves.easeOutBack,
  )
  .rotate(
    begin: -0.6,
    end: 0,
    duration: const Duration(milliseconds: 850),
    curve: Curves.easeOutCubic,
  )
  .fadeIn(duration: const Duration(milliseconds: 600));
}

  Widget _buildBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: gradient.colors.first.withValues(alpha: 0.2),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          fontSize: 13,
          letterSpacing: 0.3,
        ),
      ),
    )
        .animate(delay: 200.ms)
        .slideY(begin: 0.3, end: 0, duration: const Duration(milliseconds: 600))
        .fadeIn(duration: const Duration(milliseconds: 500));
  }

  Widget _buildTitle() {
    return Text(
      title,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w900,
        color: Color(0xFF1A1A1A),
        height: 1.35,
        letterSpacing: -0.5,
      ),
    )
        .animate(delay: 350.ms)
        .slideY(
          begin: 0.3,
          end: 0,
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeOut,
        )
        .fadeIn(duration: const Duration(milliseconds: 600));
  }

  Widget _buildDescription() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Text(
        description,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 16,
          color: Colors.grey.shade700,
          height: 1.8,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.2,
        ),
      ),
    )
        .animate(delay: 500.ms)
        .slideY(
          begin: 0.3,
          end: 0,
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeOut,
        )
        .fadeIn(duration: const Duration(milliseconds: 600));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            backgroundColor,
            backgroundColor.withValues(alpha: 0.7),
            Colors.white,
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              _buildGlow(),
              _buildCentralIcon(),
              _buildSparkle(
                top: 25,
                left: 115,
                size: 22,
                color: const Color(0xFF26D4E4),
                delay: 0.ms,
              ),
              _buildSparkle(
                top: 185,
                left: 40,
                size: 18,
                color: const Color(0xFF7C4DFF),
                delay: 300.ms,
              ),
            ],
          ),
          const SizedBox(height: 45),
          _buildBadge(),
          const SizedBox(height: 24),
          _buildTitle(),
          const SizedBox(height: 18),
          _buildDescription(),
        ],
      ),
    );
  }
}
