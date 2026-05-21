import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ─────────────────────────────────────────────
// COLORS
// ─────────────────────────────────────────────
class _C {
  static const cardBlue1 = Color(0xFF4A8DF4);
  static const purple = Color(0xFF7C4DFF);
  static const muted = Color(0xFF8899BB);
  static const white = Color(0xFFFFFFFF);
  static const border = Color(0x80C8D2F0);
}

// ============================================================================
// 1. MAIN SCREEN: Progress Tracking
// ============================================================================
class ProgressTrackingScreen extends StatefulWidget {
  const ProgressTrackingScreen({super.key});

  @override
  State<ProgressTrackingScreen> createState() => _ProgressTrackingScreenState();
}

class _ProgressTrackingScreenState extends State<ProgressTrackingScreen> {
  final int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDAEAF7),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    PostureChartWidget(), // Placeholder for missing widget
                    SizedBox(height: 16),
                    BeforeAfterWidget(),
                    SizedBox(height: 16),
                    WeeklyStatsWidget(),
                    SizedBox(height: 16),
                  ],
                ),
              ),
            ),
            _BottomNav(
              activeIndex: _selectedIndex,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(Icons.chevron_left, color: Color(0xFF1A2B4A), size: 22),
          ),
          const Text(
            'Progress Tracking',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A2B4A),
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(width: 36), // To balance the back button
        ],
      ),
    );
  }
}

// ============================================================================
// 2. WEEKLY STATS WIDGET
// ============================================================================
class WeeklyStatsWidget extends StatelessWidget {
  const WeeklyStatsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Weekly stats',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF1A2B4A)),
            ),
            GestureDetector(
              onTap: () {},
              child: const Text('See all', style: TextStyle(fontSize: 13, color: Color(0xFF7FA8D4))),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _buildStatCard(Icons.bar_chart_rounded, '50.0K')),
            const SizedBox(width: 10),
            Expanded(child: _buildStatCard(Icons.calendar_today_rounded, '53.8K')),
            const SizedBox(width: 10),
            Expanded(child: _buildStatCard(Icons.trending_up_rounded, '3.2%')),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(IconData icon, String value) {
    const iconColor = Color(0xFF5B8DEF);
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.07), blurRadius: 10, offset: const Offset(0, 3)),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(color: iconColor.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(height: 6),
          Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF1A2B4A))),
        ],
      ),
    );
  }
}

// ============================================================================
// 3. BEFORE / AFTER WIDGET & PAINTER
// ============================================================================
class BeforeAfterWidget extends StatelessWidget {
  const BeforeAfterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Before/after comparison visuals',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF1A2B4A)),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _buildBodyCard(isAfter: false)),
            const SizedBox(width: 10),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8, offset: const Offset(0, 2))],
              ),
              child: const Icon(Icons.arrow_forward, color: Color(0xFF5B8DEF), size: 18),
            ),
            const SizedBox(width: 10),
            Expanded(child: _buildBodyCard(isAfter: true)),
          ],
        ),
      ],
    );
  }

  Widget _buildBodyCard({required bool isAfter}) {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        color: const Color(0xFF1E2A3A),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF263548), Color(0xFF1A2332)],
                ),
              ),
            ),
            CustomPaint(size: const Size(80, 140), painter: BodySilhouettePainter(isAfter: isAfter)),
            Positioned(
              bottom: 10,
              child: Text(
                isAfter ? 'After' : 'Before',
                style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 11, letterSpacing: 0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BodySilhouettePainter extends CustomPainter {
  final bool isAfter;
  const BodySilhouettePainter({required this.isAfter});

  @override
  void paint(Canvas canvas, Size size) {
    final bodyPaint = Paint()
      ..color = const Color(0xFF5B8BBD).withValues(alpha: 0.7)
      ..style = PaintingStyle.fill;

    final spinePaint = Paint()
      ..color = isAfter ? const Color(0xFFE05A7A).withValues(alpha: 0.85) : const Color(0xFF5B8BBD).withValues(alpha: 0.5)
      ..style = PaintingStyle.fill
      ..strokeWidth = 3;

    final cx = size.width / 2;

    // Head & Neck
    canvas.drawOval(Rect.fromCenter(center: Offset(cx, size.height * 0.07), width: size.width * 0.28, height: size.height * 0.13), bodyPaint);
    canvas.drawPath(Path()..addRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx, size.height * 0.155), width: size.width * 0.13, height: size.height * 0.055), const Radius.circular(4))), bodyPaint);

    // Shoulders
    canvas.drawPath(Path()..moveTo(cx - size.width * 0.38, size.height * 0.22)..quadraticBezierTo(cx - size.width * 0.20, size.height * 0.165, cx, size.height * 0.175)..quadraticBezierTo(cx + size.width * 0.20, size.height * 0.165, cx + size.width * 0.38, size.height * 0.22)..lineTo(cx + size.width * 0.38, size.height * 0.30)..lineTo(cx - size.width * 0.38, size.height * 0.30)..close(), bodyPaint);

    // Torso
    canvas.drawPath(Path()..moveTo(cx - size.width * 0.22, size.height * 0.22)..lineTo(cx + size.width * 0.22, size.height * 0.22)..lineTo(cx + size.width * 0.19, size.height * 0.55)..quadraticBezierTo(cx + size.width * 0.18, size.height * 0.60, cx + size.width * 0.22, size.height * 0.64)..lineTo(cx - size.width * 0.22, size.height * 0.64)..quadraticBezierTo(cx - size.width * 0.18, size.height * 0.60, cx - size.width * 0.19, size.height * 0.55)..close(), bodyPaint);

    // Arms
    canvas.drawPath(Path()..moveTo(cx - size.width * 0.38, size.height * 0.22)..lineTo(cx - size.width * 0.48, size.height * 0.45)..quadraticBezierTo(cx - size.width * 0.50, size.height * 0.55, cx - size.width * 0.45, size.height * 0.60)..lineTo(cx - size.width * 0.35, size.height * 0.60)..lineTo(cx - size.width * 0.28, size.height * 0.45)..lineTo(cx - size.width * 0.22, size.height * 0.28)..close(), bodyPaint);
    canvas.drawPath(Path()..moveTo(cx + size.width * 0.38, size.height * 0.22)..lineTo(cx + size.width * 0.48, size.height * 0.45)..quadraticBezierTo(cx + size.width * 0.50, size.height * 0.55, cx + size.width * 0.45, size.height * 0.60)..lineTo(cx + size.width * 0.35, size.height * 0.60)..lineTo(cx + size.width * 0.28, size.height * 0.45)..lineTo(cx + size.width * 0.22, size.height * 0.28)..close(), bodyPaint);

    // Hips
    canvas.drawPath(Path()..moveTo(cx - size.width * 0.22, size.height * 0.60)..quadraticBezierTo(cx, size.height * 0.68, cx + size.width * 0.22, size.height * 0.60)..lineTo(cx + size.width * 0.22, size.height * 0.66)..quadraticBezierTo(cx, size.height * 0.74, cx - size.width * 0.22, size.height * 0.66)..close(), bodyPaint);

    // Legs
    canvas.drawPath(Path()..moveTo(cx - size.width * 0.20, size.height * 0.64)..lineTo(cx - size.width * 0.22, size.height * 0.88)..quadraticBezierTo(cx - size.width * 0.22, size.height * 0.94, cx - size.width * 0.16, size.height * 0.97)..lineTo(cx - size.width * 0.06, size.height * 0.97)..lineTo(cx - size.width * 0.02, size.height * 0.64)..close(), bodyPaint);
    canvas.drawPath(Path()..moveTo(cx + size.width * 0.02, size.height * 0.64)..lineTo(cx + size.width * 0.06, size.height * 0.97)..lineTo(cx + size.width * 0.16, size.height * 0.97)..quadraticBezierTo(cx + size.width * 0.22, size.height * 0.94, cx + size.width * 0.22, size.height * 0.88)..lineTo(cx + size.width * 0.20, size.height * 0.64)..close(), bodyPaint);

    // Spine Highlight
    if (isAfter) {
      canvas.drawPath(Path()..moveTo(cx - size.width * 0.025, size.height * 0.175)..quadraticBezierTo(cx + size.width * 0.04, size.height * 0.30, cx + size.width * 0.03, size.height * 0.45)..quadraticBezierTo(cx + size.width * 0.02, size.height * 0.58, cx, size.height * 0.64)..lineTo(cx + size.width * 0.04, size.height * 0.64)..quadraticBezierTo(cx + size.width * 0.06, size.height * 0.58, cx + size.width * 0.07, size.height * 0.45)..quadraticBezierTo(cx + size.width * 0.08, size.height * 0.30, cx + size.width * 0.015, size.height * 0.175)..close(), spinePaint);
    }
  }

  @override
  bool shouldRepaint(covariant BodySilhouettePainter oldDelegate) => oldDelegate.isAfter != isAfter;
}

// ─────────────────────────────────────────────
// BOTTOM NAV
// ─────────────────────────────────────────────
class _BottomNav extends StatelessWidget {
  const _BottomNav({required this.activeIndex});

  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: _C.white.withValues(alpha: 0.88),
            border: Border(top: BorderSide(color: _C.border)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _NavItem(
                icon: Icons.home_rounded,
                label: 'Home',
                active: activeIndex == 0,
              ),
              _NavItem(
                icon: Icons.fitness_center_rounded,
                label: 'Workout',
                active: activeIndex == 1,
              ),
              GestureDetector(
                onTap: () {},
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        gradient: const LinearGradient(
                          colors: [_C.cardBlue1, _C.purple],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _C.cardBlue1.withValues(alpha: 0.4),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.document_scanner_rounded,
                        color: _C.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Scan',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 9,
                        color: _C.muted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              _NavItem(
                icon: Icons.bar_chart_rounded,
                label: 'Progress',
                active: activeIndex == 3,
              ),
              _NavItem(
                icon: Icons.person_rounded,
                label: 'Profile',
                active: activeIndex == 4,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
  });
  final IconData icon;
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 22, color: active ? _C.cardBlue1 : _C.muted),
        const SizedBox(height: 3),
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 9,
            fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            color: active ? _C.cardBlue1 : _C.muted,
          ),
        ),
      ],
    );
  }
}


// ============================================================================
// 5. POSTURE CHART PLACEHOLDER (Added to prevent errors)
// ============================================================================
class PostureChartWidget extends StatelessWidget {
  const PostureChartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
      ),
      child: const Center(
        child: Text(
          'PostureChartWidget\n(Placeholder)',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}