import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HeatmapCard extends StatelessWidget {
  final Map<int, int> data;
  final Color accentColor;
  final Color cardColor;
  final Color surfaceColor;
  final Color borderColor;
  final Color textColor;
  final Color mutedColor;

  const HeatmapCard({
    super.key,
    required this.data,
    this.accentColor = const Color(0xFF60A5FA),
    this.cardColor = const Color(0xFF1E293B),
    this.surfaceColor = const Color(0xFF334155),
    this.borderColor = const Color(0xFF334155),
    this.textColor = const Color(0xFFF1F5F9),
    this.mutedColor = const Color(0xFF64748B),
  });

  Color _cellColor(int value) {
    if (value == 0) return surfaceColor;
    if (value == 1) return accentColor.withValues(alpha: 0.2);
    if (value == 2) return accentColor.withValues(alpha: 0.4);
    if (value == 3) return accentColor.withValues(alpha: 0.6);
    if (value >= 4) return accentColor.withValues(alpha: 0.8);
    return surfaceColor;
  }

  @override
  Widget build(BuildContext context) {
    const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: borderColor.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'This Week',
            style: GoogleFonts.urbanist(
              color: textColor,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(7, (i) {
              final value = data[i] ?? 0;
              return Column(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: _cellColor(value),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        '$value',
                        style: GoogleFonts.urbanist(
                          color: value > 0 ? textColor : mutedColor,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    days[i],
                    style: GoogleFonts.urbanist(
                      color: mutedColor,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}
