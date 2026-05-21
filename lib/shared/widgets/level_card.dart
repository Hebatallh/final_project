import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LevelCard extends StatelessWidget {
  final int level;
  final int xp;
  final int xpPerLevel;
  final Color accentColor;
  final Color cardColor;
  final Color borderColor;
  final Color textColor;
  final Color secondaryTextColor;
  final Color trackColor;

  const LevelCard({
    super.key,
    required this.level,
    required this.xp,
    this.xpPerLevel = 100,
    this.accentColor = const Color(0xFF60A5FA),
    this.cardColor = const Color(0xFF1E293B),
    this.borderColor = const Color(0xFF334155),
    this.textColor = const Color(0xFFF1F5F9),
    this.secondaryTextColor = const Color(0xFF94A3B8),
    this.trackColor = const Color(0xFF1E293B),
  });

  @override
  Widget build(BuildContext context) {
    final double progress = (xp / (level * xpPerLevel)).clamp(0.0, 1.0);
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: borderColor.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 68,
            height: 68,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 68,
                  height: 68,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 4,
                    backgroundColor: trackColor,
                    valueColor: AlwaysStoppedAnimation<Color>(accentColor),
                  ),
                ),
                Text(
                  '$level',
                  style: GoogleFonts.urbanist(
                    color: textColor,
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Fitness Level $level',
                  style: GoogleFonts.urbanist(
                    color: textColor,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${xp % (level * xpPerLevel)} / ${level * xpPerLevel} XP',
                  style: GoogleFonts.urbanist(
                    color: secondaryTextColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: trackColor,
                    valueColor: AlwaysStoppedAnimation<Color>(accentColor),
                    minHeight: 6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
