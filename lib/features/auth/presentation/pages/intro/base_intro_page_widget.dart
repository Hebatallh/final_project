import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

class BaseIntroPageWidget extends StatelessWidget {
  final String title;
  final String description;
  final String label;
  final IconData icon;
  final LinearGradient gradient;

  const BaseIntroPageWidget({
    super.key,
    required this.title,
    required this.description,
    required this.label,
    required this.icon,
    required this.gradient,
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
          .moveY(
            begin: -4,
            end: 4,
            duration: const Duration(milliseconds: 2000),
            curve: Curves.easeInOut,
            delay: delay,
          )
          .then()
          .moveY(
            begin: 4,
            end: -4,
            duration: const Duration(milliseconds: 2000),
            curve: Curves.easeInOut,
          ),
    );
  }
Widget _buildCentralIcon() {
  return Container(
    width: 125,
    height: 125,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: gradient,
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
        style: GoogleFonts.urbanist(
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

  Widget _buildTitle(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Text(
      title,
      textAlign: TextAlign.center,
      style: GoogleFonts.urbanist(
        fontSize: 28,
        fontWeight: FontWeight.w900,
        color: cs.onSurface,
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

  Widget _buildDescription(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Text(
        description,
        textAlign: TextAlign.center,
        style: GoogleFonts.urbanist(
          fontSize: 16,
          color: cs.onSurface.withValues(alpha: 0.6),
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
      color: Theme.of(context).colorScheme.surface,
      
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              _buildGlow(),
              _buildCentralIcon(),
              _buildSparkle(
                top: 20,
                left: 110,
                size: 18,
                color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.6),
                delay: 0.ms,
              ),
              _buildSparkle(
                top: 150,
                left: 35,
                size: 14,
                color: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.6),
                delay: 300.ms,
              ),
            ],
          ),
          const SizedBox(height: 45),
          _buildBadge(),
          const SizedBox(height: 24),
          _buildTitle(context),
          const SizedBox(height: 18),
          _buildDescription(context),
        ],
      ),
    );
  }
}
