import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProgressRow extends StatelessWidget {
  final String label;
  final double value;
  final Color color;
  final Color backgroundColor;
  final Color labelColor;

  const ProgressRow({
    super.key,
    required this.label,
    required this.value,
    required this.color,
    this.backgroundColor = const Color(0xFF1E293B),
    this.labelColor = const Color(0xFF94A3B8),
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.urbanist(
              color: labelColor,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: value,
              backgroundColor: backgroundColor,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }
}
