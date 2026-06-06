import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:finalproject/shared/widgets/pages/base_page.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/size_config.dart';

// ── أضف هذا الـ import لصفحة Intelligence Center ──
import 'package:finalproject/features/auth/presentation/pages/intelligence_center_screen.dart';

Future<String>? _cu;
Future<String> _un() => _cu ??= () async {
      final u = FirebaseAuth.instance.currentUser;
      if (u == null) return 'User';
      return (await FirebaseFirestore.instance
                  .collection('users')
                  .doc(u.uid)
                  .get())
              .data()?['username'] as String? ??
          'User';
    }();

String _in(String n) {
  final p = n.trim().split(' ');
  return p.length >= 2
      ? '${p[0][0]}${p[1][0]}'.toUpperCase()
      : n.isNotEmpty
          ? n[0].toUpperCase()
          : 'U';
}

class HomePage extends BasePage {
  const HomePage({super.key});

  @override
  Widget buildBody(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final sp = AppSpacing.instance;
    return FutureBuilder<String>(
      future: _un(),
      builder: (_, s) {
        final n = s.data ?? 'User';
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: sp.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              sp.verticalLG,
              _bar(context, n, cs, sp),
              sp.verticalLG,
              _health(cs),
              sp.verticalLG,
              _hdr('Quick Actions', null, cs),
              sp.verticalSM,
              Row(
                children: [
                  Expanded(
                    child: _act(
                      context,
                      Icons.document_scanner_outlined,
                      'New Scan',
                      'Upload X-ray or MRI',
                      cs,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _act(
                      context,
                      Icons.lightbulb_outline_rounded,
                      'Daily Tips',
                      'Personalised advice',
                      cs,
                    ),
                  ),
                ],
              ),
              sp.verticalLG,

              // ══════════════════════════════════════════
              // Intelligence Center Banner
              // ══════════════════════════════════════════
              _intelligenceBanner(context, cs),
              sp.verticalLG,

              _hdr('Recent Analysis', 'View All', cs),
              sp.verticalSM,
              _analysis(cs),
              const SizedBox(height: 100),
            ],
          ),
        );
      },
    );
  }

  // ─── Intelligence Center Banner ──────────────────────────
  Widget _intelligenceBanner(BuildContext context, ColorScheme cs) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (_, animation, _) =>
              const IntelligenceCenterScreen(),
          transitionsBuilder: (_, animation, _, child) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(1.0, 0.0),
                end: Offset.zero,
              ).animate(CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
              )),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 350),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF1565C0), Color(0xFF0097A7)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(AppRadius.md),
          boxShadow: [
            BoxShadow(
              color: cs.primary.withValues(alpha: 0.35),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon container
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.dashboard_customize_outlined,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 14),

            // Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Intelligence Center',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Analytics, AI insights & global stats',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.78),
                      fontSize: 11.5,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),

            // Arrow
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 13,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── App Bar Row ──────────────────────────────────────────
  Widget _bar(BuildContext context, String n, ColorScheme cs, AppSpacing sp) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good morning',
                style: AppTextStyles.instance.labelLarge.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
              sp.verticalXS,
              Text(
                n,
                style: AppTextStyles.instance.titleLarge.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 22,
                  letterSpacing: -0.5,
                  color: cs.onSurface,
                ),
              ),
            ],
          ),
        ),
        _cir(
          40,
          cs.surface,
          shadows: Elevation.level2(cs.surface, cs.shadow),
          child: Stack(
            children: [
              Center(
                child: Icon(
                  Icons.notifications_outlined,
                  size: 20,
                  color: cs.onSurface,
                ),
              ),
              Positioned(top: 8, right: 8, child: _dot(8, AppColors.error)),
            ],
          ),
        ),
        sp.horizontalSM,
        _cir(
          40,
          null,
          shadows: [
            BoxShadow(
              color: cs.primary.withValues(alpha: 0.35),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
          gradient: const LinearGradient(
            colors: [Color(0xFF1A73E8), Color(0xFF00C2FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          child: Center(
            child: Text(
              _in(n),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 13,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ─── Health Score Card ────────────────────────────────────
  Widget _health(ColorScheme cs) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 1400),
      curve: Curves.easeOutCubic,
      builder: (_, v, _) {
        final s = (v * 85).round();
        return Container(
          height: 140,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1565C0), Color(0xFF00B4DB)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: cs.primary.withValues(alpha: 0.4),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                top: -20,
                right: 60,
                child: _cir(100, Colors.white.withValues(alpha: 0.06)),
              ),
              Positioned(
                bottom: -30,
                right: -10,
                child: _cir(130, Colors.white.withValues(alpha: 0.05)),
              ),
              Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Spine Health Score',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '$s',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 48,
                                  fontWeight: FontWeight.w800,
                                  height: 1,
                                  letterSpacing: -2,
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.only(bottom: 8, left: 3),
                                child: Text(
                                  '/100',
                                  style: TextStyle(
                                    color: Colors.white60,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              _dot(8, AppColors.success),
                              const SizedBox(width: 5),
                              const Text(
                                'Good spine health',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 100,
                      height: 100,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CustomPaint(
                            size: const Size(100, 100),
                            painter: _Ring(v * 0.85),
                          ),
                          const Icon(
                            Icons.favorite_outline_rounded,
                            color: Colors.white,
                            size: 30,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ─── Section Header ───────────────────────────────────────
  Widget _hdr(String t, String? a, ColorScheme cs) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          t,
          style: AppTextStyles.instance.titleLarge.copyWith(
            fontWeight: FontWeight.w700,
            color: cs.onSurface,
            letterSpacing: -0.3,
          ),
        ),
        if (a != null)
          GestureDetector(
            onTap: () {},
            child: Row(
              children: [
                Text(
                  a,
                  style: AppTextStyles.instance.labelLarge.copyWith(
                    color: cs.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 12,
                  color: cs.primary,
                ),
              ],
            ),
          ),
      ],
    );
  }

  // ─── Quick Action Card ────────────────────────────────────
  Widget _act(
      BuildContext context, IconData icon, String t, String sub, ColorScheme cs) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(AppRadius.md),
          boxShadow: Elevation.level3(cs.surface, cs.shadow),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: cs.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Icon(icon, color: cs.primary, size: 22),
            ),
            const SizedBox(height: 14),
            Text(
              t,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: cs.onSurface,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              sub,
              style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Recent Analysis Card ─────────────────────────────────
  Widget _analysis(ColorScheme cs) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(AppRadius.md),
          boxShadow: Elevation.level3(cs.surface, cs.shadow),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    cs.primary.withValues(alpha: 0.15),
                    cs.secondary.withValues(alpha: 0.1),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(AppRadius.smd),
              ),
              child: Icon(
                Icons.monitor_heart_outlined,
                color: cs.primary,
                size: 24,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Lumbar Spine X-Ray',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: cs.onSurface,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'May 20, 2025',
                    style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Normal',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.success,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: cs.surfaceContainerLow.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: cs.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Helpers ──────────────────────────────────────────────
  Widget _cir(
    double s,
    Color? c, {
    List<BoxShadow>? shadows,
    Gradient? gradient,
    Widget? child,
  }) {
    return Container(
      width: s,
      height: s,
      decoration: BoxDecoration(
        color: c,
        gradient: gradient,
        shape: BoxShape.circle,
        boxShadow: shadows,
      ),
      child: child,
    );
  }

  Widget _dot(double s, Color c) => Container(
        width: s,
        height: s,
        decoration: BoxDecoration(color: c, shape: BoxShape.circle),
      );
}

// ─── Ring Painter ─────────────────────────────────────────────
class _Ring extends CustomPainter {
  _Ring(this.p);
  final double p;

  @override
  void paint(Canvas c, Size s) {
    final o = Offset(s.width / 2, s.height / 2);
    final r = s.width / 2 - 8;
    c.drawArc(
      Rect.fromCircle(center: o, radius: r),
      -math.pi / 2,
      2 * math.pi,
      false,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.15)
        ..strokeWidth = 8
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );
    c.drawArc(
      Rect.fromCircle(center: o, radius: r),
      -math.pi / 2,
      2 * math.pi * p,
      false,
      Paint()
        ..color = Colors.white
        ..strokeWidth = 8
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_Ring o) => o.p != p;
}