import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/features/auth/presentation/pages/home_page.dart';
import 'package:finalproject/features/auth/presentation/pages/recommendations_screen.dart';
import 'package:finalproject/features/auth/presentation/pages/progress_tracking_screen.dart';
import 'package:finalproject/features/auth/presentation/pages/profile_screen.dart';
import 'package:finalproject/features/scan/presentation/pages/camera_page.dart'; // ✅ CameraPage

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  final _pages = <Widget>[
    const HomeScreen(),
    const RecommendationsScreen(),
    // ✅ إزالة autoOpenCamera
    ProgressTrackingScreen(key: const ValueKey('scan_tab')),
    ProgressTrackingScreen(key: const ValueKey('progress_tab')),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: _BottomNav(
        activeIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int activeIndex;
  final ValueChanged<int> onTap;

  const _BottomNav({
    required this.activeIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final bottomPad = MediaQuery.of(context).padding.bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: bottomPad == 0 ? 16 : bottomPad + 4, left: 20, right: 20),
      child: Container(
        height: 68,
        decoration: BoxDecoration(
          color: cs.surface.withValues(alpha: 0.92),
          borderRadius: BorderRadius.circular(34),
          border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.25)),
          boxShadow: [
            BoxShadow(
              color: cs.shadow.withValues(alpha: 0.08),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            const Spacer(),
            _NavItem(icon: Icons.home_rounded, label: 'Home', isActive: activeIndex == 0, onTap: () => onTap(0)),
            const Spacer(),
            _NavItem(icon: Icons.auto_awesome_rounded, label: 'For You', isActive: activeIndex == 1, onTap: () => onTap(1)),
            const Spacer(),
            // ✅ زر Scan - يفتح CameraPage مباشرة
            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CameraScreen())),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 2),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOut,
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(17),
                      gradient: LinearGradient(
                        colors: [cs.primary, cs.secondaryContainer],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: cs.primary.withValues(alpha: 0.35),
                          blurRadius: 14,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Icon(Icons.document_scanner_rounded, color: cs.onPrimary, size: 24),
                  ),
                  Text('Scan', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: activeIndex == 2 ? cs.primary : cs.outlineVariant)),
                ],
              ),
 ),
            const Spacer(),
            _NavItem(icon: Icons.bar_chart_rounded, label: 'Progress', isActive: activeIndex == 3, onTap: () => onTap(3)),
            const Spacer(),
            _NavItem(icon: Icons.person_rounded, label: 'Profile', isActive: activeIndex == 4, onTap: () => onTap(4)),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppSpacing.instance.verticalSM,
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            width: isActive ? 44 : 28,
            height: 32,
            decoration: BoxDecoration(
              color: isActive ? cs.primary.withValues(alpha: 0.12) : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 22, color: isActive ? cs.primary : cs.outlineVariant),
          ),
          const SizedBox(height: 2),
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 180),
            style: TextStyle(
              fontSize: 10,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              color: isActive ? cs.primary : cs.outlineVariant,
            ),
            child: Text(label),
          ),
        ],
      ),
    );
  }
}