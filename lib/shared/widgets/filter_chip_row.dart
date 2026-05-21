import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FilterChipRow extends StatelessWidget {
  final List<String> filters;
  final String active;
  final ValueChanged<String> onSelect;
  final Color activeColor;
  final Color inactiveColor;
  final Color borderColor;
  final Color inactiveTextColor;

  const FilterChipRow({
    super.key,
    required this.filters,
    required this.active,
    required this.onSelect,
    this.activeColor = const Color(0xFF3B82F6),
    this.inactiveColor = const Color(0xFF334155),
    this.borderColor = const Color(0xFF334155),
    this.inactiveTextColor = const Color(0xFF94A3B8),
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((f) {
          final isActive = f == active;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => onSelect(f),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color: isActive ? activeColor : inactiveColor,
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(
                    color: isActive ? activeColor : borderColor.withValues(alpha: 0.5),
                  ),
                ),
                child: Text(
                  f,
                  style: GoogleFonts.urbanist(
                    color: isActive ? Colors.white : inactiveTextColor,
                    fontSize: 13,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
