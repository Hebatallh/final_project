import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:finalproject/features/auth/presentation/pages/recommendations_screen.dart';
import 'package:finalproject/features/auth/presentation/pages/profile_screen.dart';
import 'package:finalproject/core/theme/size_config.dart';

// ════════════════════════════════════════════════════════════════════════════
// DESIGN TOKENS
// ════════════════════════════════════════════════════════════════════════════
abstract class _Palette {
  static const bg = Color(0xFFDAEAF7);
  static const surface = Color(0xFFFFFFFF);
  static const primary = Color(0xFF4A8DF4);
  static const accent = Color(0xFF7C4DFF);
  static const success = Color(0xFF10B981);
  static const warning = Color(0xFFF59E0B);
  static const danger = Color(0xFFEF4444);
  static const text1 = Color(0xFF1A2B4A);
  static const text2 = Color(0xFF475569);
  static const text3 = Color(0xFF94A3B8);
  static const border = Color(0xFFE2E8F0);
  static const cardShadow = Color(0x14000000);
}

// ════════════════════════════════════════════════════════════════════════════
// DATA MODELS
// ════════════════════════════════════════════════════════════════════════════
class SpineScorePoint {
  const SpineScorePoint(this.month, this.score);
  final String month;
  final double score;
}

class HealthMetric {
  const HealthMetric({
    required this.label,
    required this.value,
    required this.unit,
    required this.trend,
    required this.color,
    required this.icon,
  });
  final String label;
  final double value;
  final String unit;
  final double trend;
  final Color color;
  final IconData icon;
}

class ScanResult {
  const ScanResult({
    required this.date,
    required this.score,
    required this.issues,
    required this.improvement,
  });
  final String date;
  final int score;
  final List<String> issues;
  final double improvement;
}

// ════════════════════════════════════════════════════════════════════════════
// MOCK DATA
// ════════════════════════════════════════════════════════════════════════════
const _chartData = [
  SpineScorePoint('Jan', 68),
  SpineScorePoint('Feb', 72),
  SpineScorePoint('Mar', 70),
  SpineScorePoint('Apr', 75),
  SpineScorePoint('May', 82),
  SpineScorePoint('Jun', 85),
];

const _metrics = [
  HealthMetric(
    label: 'Flexibility',
    value: 78,
    unit: '%',
    trend: 4.2,
    color: _Palette.primary,
    icon: Icons.accessibility_new_rounded,
  ),
  HealthMetric(
    label: 'Posture',
    value: 85,
    unit: '%',
    trend: 1.8,
    color: _Palette.success,
    icon: Icons.straighten_rounded,
  ),
  HealthMetric(
    label: 'Pain Level',
    value: 28,
    unit: '%',
    trend: -12.0,
    color: _Palette.danger,
    icon: Icons.favorite_rounded,
  ),
  HealthMetric(
    label: 'Mobility',
    value: 72,
    unit: '%',
    trend: 6.5,
    color: _Palette.accent,
    icon: Icons.directions_walk_rounded,
  ),
];

const _scanHistory = [
  ScanResult(
    date: 'May 31, 2026',
    score: 85,
    issues: ['Slight lumbar curve', 'Good cervical alignment'],
    improvement: 4.2,
  ),
  ScanResult(
    date: 'May 15, 2026',
    score: 81,
    issues: ['Moderate thoracic kyphosis', 'Shoulder imbalance'],
    improvement: 2.1,
  ),
  ScanResult(
    date: 'Apr 28, 2026',
    score: 75,
    issues: ['Anterior pelvic tilt', 'Forward head posture'],
    improvement: 0.0,
  ),
];

// ════════════════════════════════════════════════════════════════════════════
// BASE CLASS
// ════════════════════════════════════════════════════════════════════════════
abstract class BaseProgressWidget extends StatelessWidget {
  const BaseProgressWidget({super.key});

  Color get accentColor => _Palette.primary;
  EdgeInsets get padding => const EdgeInsets.all(20);
  String get title;

  Widget buildContent(BuildContext context);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: context.sp(16)),
      padding: EdgeInsets.all(context.sp(20)),
      decoration: BoxDecoration(
        color: _Palette.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
        ),
        boxShadow: const [
          BoxShadow(color: _Palette.cardShadow, blurRadius: 20, offset: Offset(0, 4)),
          BoxShadow(color: _Palette.cardShadow, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: buildContent(context),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════
// ANIMATED SCORE RING
// ════════════════════════════════════════════════════════════════════════════
class _ScoreRingWidget extends StatefulWidget {
  const _ScoreRingWidget({required this.score});
  final int score;

  @override
  State<_ScoreRingWidget> createState() => _ScoreRingWidgetState();
}

class _ScoreRingWidgetState extends State<_ScoreRingWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1400));
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) {
        final progress = (widget.score / 100) * _anim.value;
        return SizedBox(
          width: context.sp(88),
          height: context.sp(88),
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: context.sp(88),
                height: context.sp(88),
                child: CustomPaint(
                  painter: _RingPainter(progress: progress),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${(widget.score * _anim.value).round()}',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: _Palette.text1,
                      height: 1,
                    ),
                  ),
                  Text(
                    'Score',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      color: _Palette.text3,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({required this.progress});
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 6;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi,
      false,
      Paint()
        ..color = _Palette.border
        ..strokeWidth = 8
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    final shader = const LinearGradient(
      colors: [_Palette.primary, _Palette.accent],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ).createShader(Rect.fromCircle(center: center, radius: radius));

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      Paint()
        ..shader = shader
        ..strokeWidth = 8
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.progress != progress;
}

// ════════════════════════════════════════════════════════════════════════════
// SHARED WIDGETS
// ════════════════════════════════════════════════════════════════════════════
class _TrendBadge extends StatelessWidget {
  const _TrendBadge({required this.value, this.small = false});
  final double value;
  final bool small;

  bool get _isPositive => value >= 0;

  @override
  Widget build(BuildContext context) {
    final color = _isPositive ? _Palette.success : _Palette.danger;
    final icon = _isPositive
        ? Icons.arrow_upward_rounded
        : Icons.arrow_downward_rounded;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? 6 : 8,
        vertical: small ? 3 : 4,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: small ? 10 : 12, color: color),
          const SizedBox(width: 2),
          Text(
            '${value.abs().toStringAsFixed(1)}%',
            style: TextStyle(
              fontSize: small ? 10 : 11,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniProgressBar extends StatelessWidget {
  const _MiniProgressBar({
    required this.value,
    required this.color,
    this.height = 6,
  });
  final double value;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: Stack(
        children: [
          Container(height: height, color: color.withOpacity(0.12)),
          FractionallySizedBox(
            widthFactor: value.clamp(0, 1),
            child: Container(
              height: height,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color, color.withOpacity(0.7)],
                ),
                borderRadius: BorderRadius.circular(height),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════
// SCORE CARD
// ════════════════════════════════════════════════════════════════════════════
class _ScoreCard extends BaseProgressWidget {
  const _ScoreCard({required this.score, required this.trend});
  final int score;
  final double trend;

  @override
  String get title => 'Overall Health Score';

  @override
  Widget buildContent(BuildContext context) {
    return Row(
      children: [
        _ScoreRingWidget(score: score),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Overall Health Score',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  color: _Palette.text2,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    '$score',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      color: _Palette.text1,
                      height: 1,
                    ),
                  ),
                  const SizedBox(width: 8),
                  _TrendBadge(value: trend),
                ],
              ),
              const SizedBox(height: 8),
              _MiniProgressBar(value: score / 100, color: _Palette.primary),
              const SizedBox(height: 6),
              Text(
                'Great improvement this month!',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  color: _Palette.success,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════
// CHART CARD
// ════════════════════════════════════════════════════════════════════════════
class _ChartCard extends BaseProgressWidget {
  const _ChartCard({
    required this.data,
    required this.selectedRange,
    required this.onRangeChanged,
  });

  final List<SpineScorePoint> data;
  final String selectedRange;
  final ValueChanged<String> onRangeChanged;

  @override
  String get title => 'Score Trend';

  static const _ranges = ['1M', '3M', '6M', '1Y'];

  @override
  Widget buildContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Score Trend',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: _Palette.text1,
              ),
            ),
            Row(
              children: _ranges
                  .map((r) => _RangeChip(
                        label: r,
                        selected: r == selectedRange,
                        onTap: () => onRangeChanged(r),
                      ))
                  .toList(),
            ),
          ],
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 140,
          child: _LineChart(data: data),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: data
              .map((d) => Text(
                    d.month,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      color: _Palette.text3,
                      fontWeight: FontWeight.w500,
                    ),
                  ))
              .toList(),
        ),
      ],
    );
  }
}

class _RangeChip extends StatelessWidget {
  const _RangeChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(left: 4),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          gradient: selected
              ? const LinearGradient(
                  colors: [_Palette.primary, _Palette.accent],
                )
              : null,
          color: selected ? null : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: selected ? Colors.white : _Palette.text3,
          ),
        ),
      ),
    );
  }
}

class _LineChart extends StatefulWidget {
  const _LineChart({required this.data});
  final List<SpineScorePoint> data;

  @override
  State<_LineChart> createState() => _LineChartState();
}

class _LineChartState extends State<_LineChart>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;
  int? _hoveredIndex;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200));
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (details) {
        final w = context.size?.width ?? 300;
        final step = w / (widget.data.length - 1);
        final idx = (details.localPosition.dx / step)
            .round()
            .clamp(0, widget.data.length - 1);
        setState(() => _hoveredIndex = idx);
        HapticFeedback.selectionClick();
      },
      child: AnimatedBuilder(
        animation: _anim,
        builder: (_, __) => CustomPaint(
          painter: _ChartPainter(
            data: widget.data,
            progress: _anim.value,
            hoveredIndex: _hoveredIndex,
          ),
          size: Size.infinite,
        ),
      ),
    );
  }
}

class _ChartPainter extends CustomPainter {
  const _ChartPainter({
    required this.data,
    required this.progress,
    this.hoveredIndex,
  });

  final List<SpineScorePoint> data;
  final double progress;
  final int? hoveredIndex;

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    final minVal = data.map((e) => e.score).reduce(math.min) - 10;
    final maxVal = data.map((e) => e.score).reduce(math.max) + 5;
    final range = maxVal - minVal;

    List<Offset> pts = [];
    for (int i = 0; i < data.length; i++) {
      final x = (i / (data.length - 1)) * size.width;
      final y = size.height - ((data[i].score - minVal) / range) * size.height;
      pts.add(Offset(x, y));
    }

    canvas.save();
    canvas.clipRect(
        Rect.fromLTWH(0, 0, size.width * progress, size.height));

    final path = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (int i = 1; i < pts.length; i++) {
      final cp1 = Offset((pts[i - 1].dx + pts[i].dx) / 2, pts[i - 1].dy);
      final cp2 = Offset((pts[i - 1].dx + pts[i].dx) / 2, pts[i].dy);
      path.cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, pts[i].dx, pts[i].dy);
    }
    path
      ..lineTo(pts.last.dx, size.height)
      ..lineTo(pts.first.dx, size.height)
      ..close();

    canvas.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            _Palette.primary.withOpacity(0.2),
            _Palette.primary.withOpacity(0.0),
          ],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)),
    );

    final linePath = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (int i = 1; i < pts.length; i++) {
      final cp1 = Offset((pts[i - 1].dx + pts[i].dx) / 2, pts[i - 1].dy);
      final cp2 = Offset((pts[i - 1].dx + pts[i].dx) / 2, pts[i].dy);
      linePath.cubicTo(
          cp1.dx, cp1.dy, cp2.dx, cp2.dy, pts[i].dx, pts[i].dy);
    }

    canvas.drawPath(
      linePath,
      Paint()
        ..shader = const LinearGradient(
          colors: [_Palette.primary, _Palette.accent],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
        ..strokeWidth = 2.5
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    canvas.restore();

    for (int i = 0; i < pts.length; i++) {
      final isHovered = hoveredIndex == i;
      canvas.drawCircle(
          pts[i], isHovered ? 7 : 4, Paint()..color = _Palette.surface);
      canvas.drawCircle(
          pts[i],
          isHovered ? 5 : 3,
          Paint()
            ..shader = const LinearGradient(
              colors: [_Palette.primary, _Palette.accent],
            ).createShader(Rect.fromCircle(center: pts[i], radius: 8)));

      if (isHovered) {
        final tp = TextPainter(
          text: TextSpan(
            text: '${data[i].score.round()}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();

        final rect = RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(pts[i].dx, pts[i].dy - 24),
            width: tp.width + 16,
            height: 22,
          ),
          const Radius.circular(8),
        );

        canvas.drawRRect(
          rect,
          Paint()
            ..shader = const LinearGradient(
              colors: [_Palette.primary, _Palette.accent],
            ).createShader(rect.outerRect),
        );
        tp.paint(
          canvas,
          Offset(rect.left + 8, rect.top + (22 - tp.height) / 2),
        );
      }
    }
  }

  @override
  bool shouldRepaint(_ChartPainter old) =>
      old.progress != progress || old.hoveredIndex != hoveredIndex;
}

// ════════════════════════════════════════════════════════════════════════════
// METRICS GRID
// ════════════════════════════════════════════════════════════════════════════
class _MetricsGrid extends BaseProgressWidget {
  const _MetricsGrid({required this.metrics});
  final List<HealthMetric> metrics;

  @override
  String get title => 'Health Metrics';

  @override
  Widget buildContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Health Metrics',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: _Palette.text1,
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.4,
          children: metrics.map((m) => _MetricCard(metric: m)).toList(),
        ),
      ],
    );
  }
}

class _MetricCard extends StatefulWidget {
  const _MetricCard({required this.metric});
  final HealthMetric metric;

  @override
  State<_MetricCard> createState() => _MetricCardState();
}

class _MetricCardState extends State<_MetricCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1000));
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.metric;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: m.color.withOpacity(0.06),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: m.color.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: m.color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(m.icon, color: m.color, size: 16),
              ),
              _TrendBadge(value: m.trend, small: true),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedBuilder(
                animation: _anim,
                builder: (_, __) => Text(
                  '${(m.value * _anim.value).round()}${m.unit}',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: m.color,
                    height: 1,
                  ),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                m.label,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  color: _Palette.text2,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 6),
              AnimatedBuilder(
                animation: _anim,
                builder: (_, __) => _MiniProgressBar(
                  value: (m.value / 100) * _anim.value,
                  color: m.color,
                  height: 4,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════
// SCAN HISTORY CARD
// ════════════════════════════════════════════════════════════════════════════
class _ScanHistoryCard extends BaseProgressWidget {
  const _ScanHistoryCard({
    required this.results,
    required this.onScan,
  });

  final List<ScanResult> results;
  final VoidCallback onScan;

  @override
  String get title => 'Scan History';

  @override
  Widget buildContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Scan History',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: _Palette.text1,
              ),
            ),
            GestureDetector(
              onTap: onScan,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [_Palette.primary, _Palette.accent],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: _Palette.primary.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.document_scanner_rounded,
                        color: Colors.white, size: 14),
                    const SizedBox(width: 6),
                    Text(
                      'New Scan',
                      style: GoogleFonts.plusJakartaSans(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...results.map((r) => _ScanItem(result: r)),
      ],
    );
  }
}

class _ScanItem extends StatelessWidget {
  const _ScanItem({required this.result});
  final ScanResult result;

  Color get _scoreColor {
    if (result.score >= 80) return _Palette.success;
    if (result.score >= 60) return _Palette.warning;
    return _Palette.danger;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _Palette.bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _Palette.border),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: _scoreColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '${result.score}',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: _scoreColor,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  result.date,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: _Palette.text1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  result.issues.first,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    color: _Palette.text2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (result.improvement > 0)
            _TrendBadge(value: result.improvement, small: true),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════
// SCAN SOURCE — OOP: abstract interface
// ════════════════════════════════════════════════════════════════════════════
abstract class ScanSource {
  Widget buildViewfinderContent(BuildContext context, double scanProgress);
  Future<void> prepare();
  void dispose();
}

class MockScanSource extends ScanSource {
  @override
  Widget buildViewfinderContent(BuildContext context, double scanProgress) {
    return CustomPaint(
      size: const Size(140, 280),
      painter: _FullBodyPainter(scanProgress: scanProgress),
    );
  }

  @override
  Future<void> prepare() async {
    await Future.delayed(const Duration(milliseconds: 200));
  }

  @override
  void dispose() {}
}

// ════════════════════════════════════════════════════════════════════════════
// CAMERA SCAN OVERLAY
// ════════════════════════════════════════════════════════════════════════════
class _CameraScanOverlay extends StatefulWidget {
  const _CameraScanOverlay({required this.onClose, required this.onComplete});
  final VoidCallback onClose;
  final ValueChanged<ScanResult> onComplete;

  @override
  State<_CameraScanOverlay> createState() => _CameraScanOverlayState();
}

class _CameraScanOverlayState extends State<_CameraScanOverlay>
    with TickerProviderStateMixin {
  final ScanSource _source = MockScanSource();

  late AnimationController _scanLine;
  late AnimationController _pulse;
  late AnimationController _fadeIn;
  bool _scanning = false;
  bool _analyzed = false;
  double _analysisProgress = 0;

  @override
  void initState() {
    super.initState();
    _scanLine = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 2000))
      ..repeat();
    _pulse = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1500))
      ..repeat(reverse: true);
    _fadeIn = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 400))
      ..forward();
  }

  @override
  void dispose() {
    _source.dispose();
    _scanLine.dispose();
    _pulse.dispose();
    _fadeIn.dispose();
    super.dispose();
  }

  Future<void> _startScan() async {
    HapticFeedback.mediumImpact();
    await _source.prepare();
    if (!mounted) return;
    setState(() => _scanning = true);
    _animateProgress();
  }

  void _animateProgress() {
    const step = 0.04;
    const delay = Duration(milliseconds: 90);

    Future<void> increment() async {
      if (!mounted) return;
      if (_analysisProgress < 1.0) {
        setState(() => _analysisProgress += step);
        await Future.delayed(delay);
        await increment();
      } else {
        setState(() => _analyzed = true);
        HapticFeedback.heavyImpact();
      }
    }

    increment();
  }

  static const _cyan = Color(0xFF00D4FF);
  static const _violet = Color(0xFF7B61FF);
  static const _mint = Color(0xFF00F5C4);
  static const _darkCard = Color(0xFF0E1620);

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeIn,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF080D14), Color(0xFF0A1628)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: _analyzed ? _buildResult() : _buildViewfinder(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: widget.onClose,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.07),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.white.withOpacity(0.1),
                  width: 1,
                ),
              ),
              child: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.white,
                size: 16,
              ),
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Text(
                  'SpineAI',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: -0.3,
                  ),
                ),
                Text(
                  'Posture Analysis',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    color: _cyan,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [_cyan, _violet],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'AI',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildViewfinder() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedBuilder(
          animation: _pulse,
          builder: (_, __) {
            final glowOpacity = 0.15 + _pulse.value * 0.15;
            return Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 296,
                  height: 396,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: _cyan.withOpacity(glowOpacity),
                        blurRadius: 32,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 280,
                  height: 380,
                  decoration: BoxDecoration(
                    color: _darkCard,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: _cyan.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CustomPaint(
                        size: const Size(280, 380),
                        painter: _GridPainter(),
                      ),
                      _source.buildViewfinderContent(
                        context,
                        _scanning ? _analysisProgress : 0,
                      ),
                      if (_scanning)
                        AnimatedBuilder(
                          animation: _scanLine,
                          builder: (_, __) => Positioned(
                            top: 8 + _scanLine.value * 364,
                            left: 0,
                            right: 0,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  height: 40,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.transparent,
                                        _cyan.withOpacity(0.06),
                                        _cyan.withOpacity(0.12),
                                        _cyan.withOpacity(0.06),
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  height: 1.5,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.transparent,
                                        _cyan.withOpacity(0.6),
                                        _cyan,
                                        _cyan.withOpacity(0.6),
                                        Colors.transparent,
                                      ],
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: _cyan.withOpacity(0.8),
                                        blurRadius: 6,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      if (_scanning && _analysisProgress > 0.3)
                        _AnalysisDotsOverlay(progress: _analysisProgress),
                    ],
                  ),
                ),
                ..._buildCornerBrackets(),
              ],
            );
          },
        ),
        const SizedBox(height: 28),
        if (_scanning) ...[
          _AnalysisSteps(progress: _analysisProgress),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Analyzing...',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        color: Colors.white.withOpacity(0.5),
                        letterSpacing: 0.5,
                      ),
                    ),
                    Text(
                      '${(_analysisProgress * 100).round()}%',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: _cyan,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Container(
                    height: 5,
                    color: Colors.white.withOpacity(0.07),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: _analysisProgress,
                      child: Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [_cyan, _violet],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: _cyan,
                              blurRadius: 6,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ] else ...[
          Text(
            'Stand straight · Full body visible',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13,
              color: Colors.white60,
              letterSpacing: 0.3,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 28),
          GestureDetector(
            onTap: () => _startScan(),
            child: AnimatedBuilder(
              animation: _pulse,
              builder: (_, child) {
                return Container(
                  width: 76,
                  height: 76,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [_cyan, _violet],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: _cyan.withOpacity(0.25 + _pulse.value * 0.2),
                        blurRadius: 24 + _pulse.value * 12,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: child,
                );
              },
              child: const Icon(
                Icons.document_scanner_rounded,
                color: Colors.white,
                size: 30,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'TAP TO SCAN',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 10,
              color: _cyan,
              fontWeight: FontWeight.w700,
              letterSpacing: 2.5,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildResult() {
    final result = ScanResult(
      date: 'Just now',
      score: 87,
      issues: ['Improved cervical alignment', 'Strong lumbar support'],
      improvement: 2.4,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _mint.withOpacity(0.1),
              border:
                  Border.all(color: _mint.withOpacity(0.4), width: 1.5),
            ),
            child: const Icon(Icons.check_rounded, color: _mint, size: 32),
          ),
          const SizedBox(height: 12),
          Text(
            'Scan Complete',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Your posture has been analyzed',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              color: Colors.white.withOpacity(0.4),
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: _darkCard,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: _mint.withOpacity(0.2), width: 1),
              boxShadow: [
                BoxShadow(
                  color: _mint.withOpacity(0.06),
                  blurRadius: 24,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [_mint, _cyan],
                      ).createShader(bounds),
                      child: Text(
                        '${result.score}',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 72,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          height: 1,
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 12),
                      child: Text(
                        ' / 100',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 5),
                  decoration: BoxDecoration(
                    color: _mint.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _mint.withOpacity(0.3)),
                  ),
                  child: Text(
                    'Excellent Posture',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: _mint,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Container(
                    height: 6,
                    color: Colors.white.withOpacity(0.06),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: result.score / 100,
                      child: Container(
                        decoration: const BoxDecoration(
                          gradient:
                              LinearGradient(colors: [_mint, _cyan]),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ...result.issues.map((issue) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: _mint.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.check_rounded,
                                color: _mint, size: 12),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              issue,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.65),
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )),
              ],
            ),
          ),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: () {
              widget.onComplete(result);
              widget.onClose();
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [_cyan, _violet]),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: _cyan.withOpacity(0.25),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  'Save Results',
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: widget.onClose,
            child: Text(
              'Discard',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13,
                color: Colors.white.withOpacity(0.3),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildCornerBrackets() {
    const size = 32.0;
    const thickness = 2.5;
    final glowOpacity = 0.6 + _pulse.value * 0.4;

    Widget corner(bool flipX, bool flipY) {
      return Transform.scale(
        scaleX: flipX ? -1 : 1,
        scaleY: flipY ? -1 : 1,
        child: SizedBox(
          width: size,
          height: size,
          child: CustomPaint(
            painter: _CornerPainter(
              color: const Color(0xFF00D4FF).withOpacity(glowOpacity),
              thickness: thickness,
            ),
          ),
        ),
      );
    }

    return [
      Positioned(top: -1, left: -1, child: corner(false, false)),
      Positioned(top: -1, right: -1, child: corner(true, false)),
      Positioned(bottom: -1, left: -1, child: corner(false, true)),
      Positioned(bottom: -1, right: -1, child: corner(true, true)),
    ];
  }
}

// ════════════════════════════════════════════════════════════════════════════
// PAINTERS & OVERLAYS
// ════════════════════════════════════════════════════════════════════════════
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.03)
      ..strokeWidth = 0.5;

    const step = 28.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_GridPainter old) => false;
}

class _AnalysisDotsOverlay extends StatelessWidget {
  const _AnalysisDotsOverlay({required this.progress});
  final double progress;

  static const _points = [
    (0.5, 0.12),
    (0.5, 0.22),
    (0.5, 0.32),
    (0.5, 0.44),
    (0.5, 0.55),
  ];

  @override
  Widget build(BuildContext context) {
    final visibleCount = (_points.length * progress).ceil();
    return Stack(
      children: [
        for (int i = 0; i < visibleCount && i < _points.length; i++)
          Positioned(
            left: _points[i].$1 * 140 - 5 + 70,
            top: _points[i].$2 * 280 - 5,
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF00D4FF).withOpacity(0.9),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00D4FF).withOpacity(0.6),
                    blurRadius: 8,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _AnalysisSteps extends StatelessWidget {
  const _AnalysisSteps({required this.progress});
  final double progress;

  static const _steps = [
    'Detecting body outline',
    'Mapping spine curvature',
    'Measuring alignment angles',
    'Generating health score',
  ];

  @override
  Widget build(BuildContext context) {
    final activeStep =
        (progress * _steps.length).floor().clamp(0, _steps.length - 1);
    return Column(
      children: List.generate(_steps.length, (i) {
        final done = i < activeStep;
        final active = i == activeStep;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: done
                      ? const Color(0xFF00F5C4).withOpacity(0.2)
                      : active
                          ? const Color(0xFF00D4FF).withOpacity(0.2)
                          : Colors.white.withOpacity(0.05),
                  border: Border.all(
                    color: done
                        ? const Color(0xFF00F5C4)
                        : active
                            ? const Color(0xFF00D4FF)
                            : Colors.white.withOpacity(0.15),
                    width: 1.5,
                  ),
                ),
                child: done
                    ? const Icon(Icons.check_rounded,
                        color: Color(0xFF00F5C4), size: 9)
                    : active
                        ? const Icon(Icons.circle,
                            color: Color(0xFF00D4FF), size: 6)
                        : null,
              ),
              const SizedBox(width: 8),
              Text(
                _steps[i],
                style: TextStyle(
                  fontSize: 12,
                  color: done
                      ? const Color(0xFF00F5C4).withOpacity(0.8)
                      : active
                          ? Colors.white.withOpacity(0.9)
                          : Colors.white.withOpacity(0.25),
                  fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _CornerPainter extends CustomPainter {
  const _CornerPainter({required this.color, required this.thickness});
  final Color color;
  final double thickness;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = thickness
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset.zero, Offset(size.width, 0), paint);
    canvas.drawLine(Offset.zero, Offset(0, size.height), paint);

    canvas.drawLine(
      Offset.zero,
      Offset(size.width, 0),
      Paint()
        ..color = color.withOpacity(0.3)
        ..strokeWidth = thickness * 3
        ..style = PaintingStyle.stroke
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );
  }

  @override
  bool shouldRepaint(_CornerPainter old) => old.color != color;
}

class _FullBodyPainter extends CustomPainter {
  const _FullBodyPainter({required this.scanProgress});
  final double scanProgress;

  @override
  void paint(Canvas canvas, Size size) {
    final bodyPaint = Paint()
      ..color = const Color(0xFF5B8BBD).withOpacity(0.6)
      ..style = PaintingStyle.fill;

    final highlightPaint = Paint()
      ..color = _Palette.primary.withOpacity(0.4 + scanProgress * 0.4)
      ..style = PaintingStyle.fill;

    final cx = size.width / 2;

    canvas.drawOval(
      Rect.fromCenter(
          center: Offset(cx, size.height * 0.07),
          width: size.width * 0.3,
          height: size.height * 0.1),
      bodyPaint,
    );
    canvas.drawRect(
      Rect.fromCenter(
          center: Offset(cx, size.height * 0.135),
          width: size.width * 0.1,
          height: size.height * 0.04),
      bodyPaint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(cx - size.width * 0.22, size.height * 0.16)
        ..lineTo(cx + size.width * 0.22, size.height * 0.16)
        ..lineTo(cx + size.width * 0.18, size.height * 0.52)
        ..lineTo(cx - size.width * 0.18, size.height * 0.52)
        ..close(),
      scanProgress > 0 ? highlightPaint : bodyPaint,
    );

    if (scanProgress > 0) {
      canvas.drawLine(
        Offset(cx, size.height * 0.16),
        Offset(cx + scanProgress * 5, size.height * 0.52),
        Paint()
          ..color = _Palette.primary.withOpacity(scanProgress)
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round,
      );
    }

    canvas.drawPath(
      Path()
        ..moveTo(cx - size.width * 0.22, size.height * 0.18)
        ..lineTo(cx - size.width * 0.38, size.height * 0.44)
        ..lineTo(cx - size.width * 0.32, size.height * 0.44)
        ..lineTo(cx - size.width * 0.16, size.height * 0.18)
        ..close(),
      bodyPaint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(cx + size.width * 0.22, size.height * 0.18)
        ..lineTo(cx + size.width * 0.38, size.height * 0.44)
        ..lineTo(cx + size.width * 0.32, size.height * 0.44)
        ..lineTo(cx + size.width * 0.16, size.height * 0.18)
        ..close(),
      bodyPaint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(cx - size.width * 0.18, size.height * 0.52)
        ..lineTo(cx - size.width * 0.18, size.height * 0.95)
        ..lineTo(cx - size.width * 0.05, size.height * 0.95)
        ..lineTo(cx - size.width * 0.02, size.height * 0.52)
        ..close(),
      bodyPaint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(cx + size.width * 0.02, size.height * 0.52)
        ..lineTo(cx + size.width * 0.05, size.height * 0.95)
        ..lineTo(cx + size.width * 0.18, size.height * 0.95)
        ..lineTo(cx + size.width * 0.18, size.height * 0.52)
        ..close(),
      bodyPaint,
    );
  }

  @override
  bool shouldRepaint(_FullBodyPainter old) =>
      old.scanProgress != scanProgress;
}

// ════════════════════════════════════════════════════════════════════════════
// WEEKLY STATS WIDGET (from file 2)
// ════════════════════════════════════════════════════════════════════════════
class WeeklyStatsWidget extends StatelessWidget {
  const WeeklyStatsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Weekly stats',
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: _Palette.text1),
            ),
            GestureDetector(
              onTap: () {},
              child: Text(
                'See all',
                style: GoogleFonts.plusJakartaSans(
                    fontSize: 13, color: const Color(0xFF7FA8D4)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
                child: _buildStatCard(Icons.bar_chart_rounded, '50.0K')),
            const SizedBox(width: 10),
            Expanded(
                child: _buildStatCard(
                    Icons.calendar_today_rounded, '53.8K')),
            const SizedBox(width: 10),
            Expanded(
                child:
                    _buildStatCard(Icons.trending_up_rounded, '3.2%')),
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
          BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 10, offset: const Offset(0, 3)),
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 4, offset: const Offset(0, 1)),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(height: 6),
          Text(value,
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: _Palette.text1)),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════
// BEFORE / AFTER WIDGET (from file 2)
// ════════════════════════════════════════════════════════════════════════════
class BeforeAfterWidget extends StatelessWidget {
  const BeforeAfterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Before/after comparison visuals',
          style: GoogleFonts.plusJakartaSans(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: _Palette.text1),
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
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2))
                ],
              ),
              child: const Icon(Icons.arrow_forward,
                  color: Color(0xFF5B8DEF), size: 18),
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
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 4)),
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 1)),
        ],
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
            CustomPaint(
                size: const Size(80, 140),
                painter: BodySilhouettePainter(isAfter: isAfter)),
            Positioned(
              bottom: 10,
              child: Text(
                isAfter ? 'After' : 'Before',
                style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 11,
                    letterSpacing: 0.5),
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
      ..color = const Color(0xFF5B8BBD).withOpacity(0.7)
      ..style = PaintingStyle.fill;

    final spinePaint = Paint()
      ..color = isAfter
          ? const Color(0xFFE05A7A).withOpacity(0.85)
          : const Color(0xFF5B8BBD).withOpacity(0.5)
      ..style = PaintingStyle.fill
      ..strokeWidth = 3;

    final cx = size.width / 2;

    canvas.drawOval(
        Rect.fromCenter(
            center: Offset(cx, size.height * 0.07),
            width: size.width * 0.28,
            height: size.height * 0.13),
        bodyPaint);
    canvas.drawPath(
        Path()
          ..addRRect(RRect.fromRectAndRadius(
              Rect.fromCenter(
                  center: Offset(cx, size.height * 0.155),
                  width: size.width * 0.13,
                  height: size.height * 0.055),
              const Radius.circular(4))),
        bodyPaint);

    canvas.drawPath(
        Path()
          ..moveTo(cx - size.width * 0.38, size.height * 0.22)
          ..quadraticBezierTo(cx - size.width * 0.20, size.height * 0.165,
              cx, size.height * 0.175)
          ..quadraticBezierTo(cx + size.width * 0.20, size.height * 0.165,
              cx + size.width * 0.38, size.height * 0.22)
          ..lineTo(cx + size.width * 0.38, size.height * 0.30)
          ..lineTo(cx - size.width * 0.38, size.height * 0.30)
          ..close(),
        bodyPaint);

    canvas.drawPath(
        Path()
          ..moveTo(cx - size.width * 0.22, size.height * 0.22)
          ..lineTo(cx + size.width * 0.22, size.height * 0.22)
          ..lineTo(cx + size.width * 0.19, size.height * 0.55)
          ..quadraticBezierTo(cx + size.width * 0.18, size.height * 0.60,
              cx + size.width * 0.22, size.height * 0.64)
          ..lineTo(cx - size.width * 0.22, size.height * 0.64)
          ..quadraticBezierTo(cx - size.width * 0.18, size.height * 0.60,
              cx - size.width * 0.19, size.height * 0.55)
          ..close(),
        bodyPaint);

    canvas.drawPath(
        Path()
          ..moveTo(cx - size.width * 0.38, size.height * 0.22)
          ..lineTo(cx - size.width * 0.48, size.height * 0.45)
          ..quadraticBezierTo(cx - size.width * 0.50, size.height * 0.55,
              cx - size.width * 0.45, size.height * 0.60)
          ..lineTo(cx - size.width * 0.35, size.height * 0.60)
          ..lineTo(cx - size.width * 0.28, size.height * 0.45)
          ..lineTo(cx - size.width * 0.22, size.height * 0.28)
          ..close(),
        bodyPaint);
    canvas.drawPath(
        Path()
          ..moveTo(cx + size.width * 0.38, size.height * 0.22)
          ..lineTo(cx + size.width * 0.48, size.height * 0.45)
          ..quadraticBezierTo(cx + size.width * 0.50, size.height * 0.55,
              cx + size.width * 0.45, size.height * 0.60)
          ..lineTo(cx + size.width * 0.35, size.height * 0.60)
          ..lineTo(cx + size.width * 0.28, size.height * 0.45)
          ..lineTo(cx + size.width * 0.22, size.height * 0.28)
          ..close(),
        bodyPaint);

    canvas.drawPath(
        Path()
          ..moveTo(cx - size.width * 0.22, size.height * 0.60)
          ..quadraticBezierTo(cx, size.height * 0.68,
              cx + size.width * 0.22, size.height * 0.60)
          ..lineTo(cx + size.width * 0.22, size.height * 0.66)
          ..quadraticBezierTo(cx, size.height * 0.74,
              cx - size.width * 0.22, size.height * 0.66)
          ..close(),
        bodyPaint);

    canvas.drawPath(
        Path()
          ..moveTo(cx - size.width * 0.20, size.height * 0.64)
          ..lineTo(cx - size.width * 0.22, size.height * 0.88)
          ..quadraticBezierTo(cx - size.width * 0.22, size.height * 0.94,
              cx - size.width * 0.16, size.height * 0.97)
          ..lineTo(cx - size.width * 0.06, size.height * 0.97)
          ..lineTo(cx - size.width * 0.02, size.height * 0.64)
          ..close(),
        bodyPaint);
    canvas.drawPath(
        Path()
          ..moveTo(cx + size.width * 0.02, size.height * 0.64)
          ..lineTo(cx + size.width * 0.06, size.height * 0.97)
          ..lineTo(cx + size.width * 0.16, size.height * 0.97)
          ..quadraticBezierTo(cx + size.width * 0.22, size.height * 0.94,
              cx + size.width * 0.22, size.height * 0.88)
          ..lineTo(cx + size.width * 0.20, size.height * 0.64)
          ..close(),
        bodyPaint);

    if (isAfter) {
      canvas.drawPath(
          Path()
            ..moveTo(cx - size.width * 0.025, size.height * 0.175)
            ..quadraticBezierTo(cx + size.width * 0.04, size.height * 0.30,
                cx + size.width * 0.03, size.height * 0.45)
            ..quadraticBezierTo(cx + size.width * 0.02, size.height * 0.58,
                cx, size.height * 0.64)
            ..lineTo(cx + size.width * 0.04, size.height * 0.64)
            ..quadraticBezierTo(cx + size.width * 0.06, size.height * 0.58,
                cx + size.width * 0.07, size.height * 0.45)
            ..quadraticBezierTo(cx + size.width * 0.08, size.height * 0.30,
                cx + size.width * 0.015, size.height * 0.175)
            ..close(),
          spinePaint);
    }
  }

  @override
  bool shouldRepaint(covariant BodySilhouettePainter oldDelegate) =>
      oldDelegate.isAfter != isAfter;
}

// ════════════════════════════════════════════════════════════════════════════
// POSTURE CHART PLACEHOLDER (from file 2)
// ════════════════════════════════════════════════════════════════════════════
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
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 10, offset: const Offset(0, 3)),
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 4, offset: const Offset(0, 1)),
        ],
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

// ════════════════════════════════════════════════════════════════════════════
// BOTTOM NAV (from file 2 — unchanged)
// ════════════════════════════════════════════════════════════════════════════
class _BottomNav extends StatelessWidget {
  const _BottomNav({required this.activeIndex, required this.onTap});
  final int activeIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: EdgeInsets.only(
            left: context.sp(8),
            right: context.sp(8),
            top: context.sp(8),
            bottom: MediaQuery.of(context).padding.bottom + context.sp(10),
          ),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.97),
            border: Border(
              top: BorderSide(
                color: const Color(0xFF4A8DF4).withOpacity(0.15),
                width: 0.5,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _buildNavItem(context, 0, Icons.home_rounded, 'Home'),
              _buildNavItem(context, 1, Icons.fitness_center_rounded, 'Workout'),
              _buildScanButton(context),
              _buildNavItem(context, 3, Icons.bar_chart_rounded, 'Progress'),
              _buildNavItem(context, 4, Icons.person_rounded, 'Profile'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, int index, IconData icon, String label) {
    final isActive = activeIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Indicator dot
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: context.sp(4),
            height: context.sp(4),
            margin: EdgeInsets.only(bottom: context.sp(4)),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive
                  ? const Color(0xFF4A8DF4)
                  : Colors.transparent,
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: EdgeInsets.all(context.sp(6)),
            decoration: BoxDecoration(
              color: isActive
                  ? const Color(0xFF4A8DF4).withOpacity(0.12)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(context.sp(10)),
            ),
            child: Icon(
              icon,
              size: context.sp(20),
              color: isActive
                  ? const Color(0xFF4A8DF4)
                  : const Color(0xFF94A3B8),
            ),
          ),
          SizedBox(height: context.sp(3)),
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: context.sp(10),
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              color: isActive
                  ? const Color(0xFF4A8DF4)
                  : const Color(0xFF94A3B8),
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScanButton(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(2),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: context.sp(8)),
          Container(
            width: context.sp(46),
            height: context.sp(46),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(context.sp(15)),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF4A8DF4), Color(0xFF7C4DFF)],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF4A8DF4).withOpacity(0.35),
                  blurRadius: context.sp(14),
                  offset: Offset(0, context.sp(4)),
                ),
              ],
            ),
            child: Icon(
              Icons.document_scanner_rounded,
              color: Colors.white,
              size: context.sp(20),
            ),
          ),
          SizedBox(height: context.sp(7)),
          Text(
            'Scan',
            style: GoogleFonts.plusJakartaSans(
              fontSize: context.sp(10),
              fontWeight: FontWeight.w600,
              color: const Color(0xFF4A8DF4),
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════
// MAIN SCREEN
// ════════════════════════════════════════════════════════════════════════════
class ProgressTrackingScreen extends StatefulWidget {
  const ProgressTrackingScreen({super.key});

  @override
  State<ProgressTrackingScreen> createState() =>
      _ProgressTrackingScreenState();
}

class _ProgressTrackingScreenState extends State<ProgressTrackingScreen> {
  final int _activeNavIndex = 3;
  String _selectedRange = '6M';
  bool _showCamera = false;
  List<ScanResult> _scanResults = List.from(_scanHistory);
  int _overallScore = 85;

  void _openCamera() {
    setState(() => _showCamera = true);
    HapticFeedback.lightImpact();
  }

  void _closeCamera() {
    setState(() => _showCamera = false);
  }

  void _onScanComplete(ScanResult result) {
    setState(() {
      _scanResults = [result, ..._scanResults];
      _overallScore = result.score;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Scan saved! Score: ${result.score}/100',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: _Palette.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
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
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(Icons.chevron_left,
                color: Color(0xFF1A2B4A), size: 22),
          ),
          Text(
            'Progress Tracking',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: _Palette.text1,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(width: 36),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _Palette.bg,
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                _buildAppBar(),
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    children: [
                      // ── من الملف الأول ──
                      _ScoreCard(score: _overallScore, trend: 1.3),
                      _ChartCard(
                        data: _chartData,
                        selectedRange: _selectedRange,
                        onRangeChanged: (r) =>
                            setState(() => _selectedRange = r),
                      ),
                      _MetricsGrid(metrics: _metrics),
                      _ScanHistoryCard(
                        results: _scanResults,
                        onScan: _openCamera,
                      ),
                      // ── من الملف الثاني ──
                      const SizedBox(height: 16),
                      const PostureChartWidget(),
                      const SizedBox(height: 16),
                      const BeforeAfterWidget(),
                      const SizedBox(height: 16),
                      const WeeklyStatsWidget(),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Bottom Nav
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _BottomNav(
              activeIndex: _activeNavIndex,
              onTap: (i) {
                if (i == 2) {
                  _openCamera();
                } else if (i == 0 || i == 1) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const RecommendationsScreen(),
                    ),
                  );
                } else if (i == 4) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProfileScreen(),
                    ),
                  );
                }
              },
            ),
          ),

          // Camera Overlay
          if (_showCamera)
            Positioned.fill(
              child: _CameraScanOverlay(
                onClose: _closeCamera,
                onComplete: _onScanComplete,
              ),
            ),
        ],
      ),
    );
  }
}

