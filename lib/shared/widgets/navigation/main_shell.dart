// lib/shared/widgets/app_bottom_nav_bar.dart

import 'package:flutter/material.dart';

// ─── Colors (مشتركة مع بقية التطبيق) ─────────────────────
const _kPrimary      = Color(0xFF1976D2);
const _kAccent       = Color(0xFF00BCD4);
const _kGrayIcon     = Color(0xFFBDBDBD);
const _kNavBg        = Colors.white;
const _kNavBorder    = Color(0x14000000);

/// نموذج عنصر الـ nav
class AppNavItem {
  final IconData icon;
  final String   label;

  const AppNavItem({required this.icon, required this.label});
}

/// العناصر الافتراضية للتطبيق
const kDefaultNavItems = [
  AppNavItem(icon: Icons.home_rounded,         label: 'Home'),
  AppNavItem(icon: Icons.lightbulb_outline_rounded, label: 'Tips'),
  AppNavItem(icon: Icons.crop_free_rounded,    label: ''),    // زر الـ scan (مركز)
  AppNavItem(icon: Icons.trending_up_rounded,  label: 'Progress'),
  AppNavItem(icon: Icons.person_outline_rounded, label: 'Profile'),
];

class AppBottomNavBar extends StatelessWidget {
  final int                currentIndex;
  final ValueChanged<int>  onTap;
  final List<AppNavItem>   items;
  final Color?             selectedColor;
  final Color?             unselectedColor;
  final bool               showLabels;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.items        = kDefaultNavItems,
    this.selectedColor,
    this.unselectedColor,
    this.showLabels   = true,
  });

  // ─── الفهرس الأوسط (زر الـ scan) ─────────────────────
  int get _centerIndex => items.length ~/ 2;

  @override
  Widget build(BuildContext context) {
    final activeColor   = selectedColor   ?? _kPrimary;
    final inactiveColor = unselectedColor ?? _kGrayIcon;

    return Container(
      height: 72,
      decoration: const BoxDecoration(
        color: _kNavBg,
        border: Border(
          top: BorderSide(color: _kNavBorder, width: 0.5),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (i) {
          final item    = items[i];
          final isCenter = i == _centerIndex;
          final isActive = i == currentIndex;

          // ─── زر الـ Scan الأوسط ─────────────────────
          if (isCenter) {
            return GestureDetector(
              onTap: () => onTap(i),
              behavior: HitTestBehavior.opaque,
              child: SizedBox(
                width: 56,
                height: 72,
                child: Center(
                  child: Container(
                    width:  54,
                    height: 54,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [_kPrimary, _kAccent],
                        begin:  Alignment.topLeft,
                        end:    Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color:      _kPrimary.withOpacity(0.35),
                          blurRadius: 12,
                          offset:     const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.crop_free_rounded,
                      color: Colors.white,
                      size:  26,
                    ),
                  ),
                ),
              ),
            );
          }

          // ─── بقية العناصر ───────────────────────────
          return GestureDetector(
            onTap: () => onTap(i),
            behavior: HitTestBehavior.opaque,
            child: SizedBox(
              width: 60,
              height: 72,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    curve:    Curves.easeOut,
                    child: Icon(
                      item.icon,
                      size:  isActive ? 26 : 22,
                      color: isActive ? activeColor : inactiveColor,
                    ),
                  ),
                  if (showLabels && item.label.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 200),
                      style: TextStyle(
                        fontSize:   10,
                        fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                        color:      isActive ? activeColor : inactiveColor,
                      ),
                      child: Text(item.label),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}