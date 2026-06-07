<<<<<<< HEAD
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:finalproject/core/theme/size_config.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/shared/widgets/backgrounds/background_gradient.dart';
import 'package:finalproject/shared/widgets/pages/base_page.dart';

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
    color: AppColors.primary,
    icon: Icons.accessibility_new_rounded,
  ),
  HealthMetric(
    label: 'Posture',
    value: 85,
    unit: '%',
    trend: 1.8,
    color: AppColors.success,
    icon: Icons.straighten_rounded,
  ),
  HealthMetric(
    label: 'Pain Level',
    value: 28,
    unit: '%',
    trend: -12.0,
    color: AppColors.error,
    icon: Icons.favorite_rounded,
  ),
  HealthMetric(
    label: 'Mobility',
    value: 72,
    unit: '%',
    trend: 6.5,
    color: AppColors.secondary,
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

  Color accentColor(BuildContext c) => Theme.of(c).colorScheme.primary;
  EdgeInsets get padding => const EdgeInsets.all(20);
  String get title;

  Widget buildContent(BuildContext context);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: context.sp(16)),
      padding: EdgeInsets.all(context.sp(20)),
      decoration: BoxDecoration(
        color: context.screenColors.surface,
        borderRadius: AppRadius.lgRadius,
        border: Border.all(
          color: context.screenColors.border,
        ),
        boxShadow: [
          BoxShadow(color: context.screenColors.cardShadow, blurRadius: 20, offset: Offset(0, 4)),
          BoxShadow(color: context.screenColors.cardShadow, blurRadius: 6, offset: Offset(0, 2)),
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
      builder: (_, _) {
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
                    style: GoogleFonts.urbanist(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: context.screenColors.text1,
                      height: 1,
                    ),
                  ),
                  Text(
                    'Score',
                    style: GoogleFonts.urbanist(
                      fontSize: 10,
                      color: context.screenColors.text3,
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
        ..color = AppColors.border
        ..strokeWidth = 8
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    final shader = LinearGradient(
      colors: [AppColors.primary, AppColors.secondary],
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
    final color = _isPositive ? context.screenColors.success : context.screenColors.danger;
    final icon = _isPositive
        ? Icons.arrow_upward_rounded
        : Icons.arrow_downward_rounded;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? 6 : 8,
        vertical: small ? 3 : 4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: small ? 10 : 12, color: color),
          const SizedBox(width: 2),
          Flexible(
            child: Text(
              '${value.abs().toStringAsFixed(1)}%',
              style: TextStyle(
                fontSize: small ? 10 : 11,
                fontWeight: FontWeight.w700,
                color: color,
              ),
              overflow: TextOverflow.ellipsis,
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
          Container(height: height, color: color.withValues(alpha: 0.12)),
          FractionallySizedBox(
            widthFactor: value.clamp(0, 1),
            child: Container(
              height: height,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color, color.withValues(alpha: 0.7)],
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
                style: GoogleFonts.urbanist(
                  fontSize: 13,
                  color: context.screenColors.text2,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    '$score',
                    style: GoogleFonts.urbanist(
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      color: context.screenColors.text1,
                      height: 1,
                    ),
                  ),
                  const SizedBox(width: 8),
                  _TrendBadge(value: trend),
                ],
              ),
              const SizedBox(height: 8),
              _MiniProgressBar(value: score / 100, color: context.screenColors.primary),
              const SizedBox(height: 6),
              Text(
                'Great improvement this month!',
                style: GoogleFonts.urbanist(
                  fontSize: 11,
                  color: context.screenColors.success,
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
              style: GoogleFonts.urbanist(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: context.screenColors.text1,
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
                    style: GoogleFonts.urbanist(
                      fontSize: 10,
                      color: context.screenColors.text3,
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
              ? LinearGradient(
                  colors: [context.screenColors.primary, context.screenColors.accent],
                )
              : null,
          color: selected ? null : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: GoogleFonts.urbanist(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: selected ? Colors.white : context.screenColors.text3,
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
        builder: (ctx, _) => CustomPaint(
          painter: _ChartPainter(
            data: widget.data,
            progress: _anim.value,
            dotFillColor: Theme.of(ctx).colorScheme.surface,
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
    required this.dotFillColor,
    this.hoveredIndex,
  });

  final List<SpineScorePoint> data;
  final double progress;
  final Color dotFillColor;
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
            AppColors.primary.withValues(alpha: 0.2),
            AppColors.primary.withValues(alpha: 0.0),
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
        ..shader = LinearGradient(
          colors: [AppColors.primary, AppColors.secondary],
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
          pts[i], isHovered ? 7 : 4, Paint()..color = dotFillColor);
      canvas.drawCircle(
          pts[i],
          isHovered ? 5 : 3,
          Paint()
            ..shader = LinearGradient(
              colors: [AppColors.primary, AppColors.secondary],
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
            ..shader = LinearGradient(
              colors: [AppColors.primary, AppColors.secondary],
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
          style: GoogleFonts.urbanist(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: context.screenColors.text1,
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
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: m.color.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: m.color.withValues(alpha: 0.15)),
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
                  color: m.color.withValues(alpha: 0.12),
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
                builder: (_, _) => Text(
                  '${(m.value * _anim.value).round()}${m.unit}',
                  style: GoogleFonts.urbanist(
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
                style: GoogleFonts.urbanist(
                  fontSize: 11,
                  color: context.screenColors.text2,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 6),
              AnimatedBuilder(
                animation: _anim,
                builder: (_, _) => _MiniProgressBar(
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
              style: GoogleFonts.urbanist(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: context.screenColors.text1,
              ),
            ),
            GestureDetector(
              onTap: onScan,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [context.screenColors.primary, context.screenColors.accent],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: context.screenColors.primary.withValues(alpha: 0.3),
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
                      style: GoogleFonts.urbanist(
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

  Color _scoreColor(BuildContext c) {
    if (result.score >= 80) return AppColors.success;
    if (result.score >= 60) return AppColors.warning;
    return AppColors.error;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.screenColors.bg,
        borderRadius: AppRadius.mdRadius,
        border: Border.all(color: context.screenColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: _scoreColor(context).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: context.screenColors.border),
            ),
            child: Center(
              child: Text(
                '${result.score}',
                style: GoogleFonts.urbanist(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: _scoreColor(context),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Score: ${result.score}',
                      style: GoogleFonts.urbanist(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: context.screenColors.text1,
                      ),
                    ),
                    const Spacer(),
                    if (result.improvement > 0)
                      _TrendBadge(value: result.improvement, small: true),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  result.date,
                  style: GoogleFonts.urbanist(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: context.screenColors.text1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  result.issues.first,
                  style: GoogleFonts.urbanist(
                    fontSize: 11,
                    color: context.screenColors.text2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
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

  static const _cyan = AppColors.scanCyan;
  static const _violet = AppColors.scanViolet;
  static const _mint = AppColors.scanMint;
  static const _darkCard = AppColors.scanCardDark;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeIn,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColorsDark.scanCardDark, const Color(0xFF0A1628)],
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
                color: Colors.white.withValues(alpha: 0.07),
                borderRadius: AppRadius.smRadius,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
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
                  style: GoogleFonts.urbanist(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: -0.3,
                  ),
                ),
                Text(
                  'Posture Analysis',
                  style: GoogleFonts.urbanist(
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
              style: GoogleFonts.urbanist(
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
          builder: (_, _) {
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
                        color: _cyan.withValues(alpha: glowOpacity),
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
                    borderRadius: AppRadius.lgRadius,
                    border: Border.all(
                      color: _cyan.withValues(alpha: 0.2),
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
                          builder: (_, _) => Positioned(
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
                                        _cyan.withValues(alpha: 0.06),
                                        _cyan.withValues(alpha: 0.12),
                                        _cyan.withValues(alpha: 0.06),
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
                                        _cyan.withValues(alpha: 0.6),
                                        _cyan,
                                        _cyan.withValues(alpha: 0.6),
                                        Colors.transparent,
                                      ],
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: _cyan.withValues(alpha: 0.8),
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
                      style: GoogleFonts.urbanist(
                        fontSize: 12,
                        color: Colors.white.withValues(alpha: 0.5),
                        letterSpacing: 0.5,
                      ),
                    ),
                    Text(
                      '${(_analysisProgress * 100).round()}%',
                      style: GoogleFonts.urbanist(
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
                    color: Colors.white.withValues(alpha: 0.07),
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
            style: GoogleFonts.urbanist(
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
                        color: _cyan.withValues(alpha: 0.25 + _pulse.value * 0.2),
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
            style: GoogleFonts.urbanist(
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
              color: _mint.withValues(alpha: 0.1),
              border:
                  Border.all(color: _mint.withValues(alpha: 0.4), width: 1.5),
            ),
            child: const Icon(Icons.check_rounded, color: _mint, size: 32),
          ),
          const SizedBox(height: 12),
          Text(
            'Scan Complete',
            style: GoogleFonts.urbanist(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Your posture has been analyzed',
            style: GoogleFonts.urbanist(
              fontSize: 12,
              color: Colors.white.withValues(alpha: 0.4),
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: _darkCard,
              borderRadius: AppRadius.lgRadius,
              border: Border.all(color: _mint.withValues(alpha: 0.2), width: 1),
              boxShadow: [
                BoxShadow(
                  color: _mint.withValues(alpha: 0.06),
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
                        style: GoogleFonts.urbanist(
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
                    color: _mint.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _mint.withValues(alpha: 0.3)),
                  ),
                  child: Text(
                    'Excellent Posture',
                    style: GoogleFonts.urbanist(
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
                    color: Colors.white.withValues(alpha: 0.06),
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
                              color: _mint.withValues(alpha: 0.1),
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
                                color: Colors.white.withValues(alpha: 0.65),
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
                    color: _cyan.withValues(alpha: 0.25),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  'Save Results',
                  style: GoogleFonts.urbanist(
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
              style: GoogleFonts.urbanist(
                fontSize: 13,
                color: Colors.white.withValues(alpha: 0.3),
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
              color: AppColors.scanCyan.withValues(alpha: glowOpacity),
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
      ..color = Colors.white.withValues(alpha: 0.03)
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
                color: AppColors.scanCyan.withValues(alpha: 0.9),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.scanCyan.withValues(alpha: 0.6),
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
                      ? AppColors.scanMint.withValues(alpha: 0.2)
                      : active
                          ? AppColors.scanCyan.withValues(alpha: 0.2)
                          : Colors.white.withValues(alpha: 0.05),
                  border: Border.all(
                    color: done
                        ? AppColors.scanMint
                        : active
                            ? AppColors.scanCyan
                            : Colors.white.withValues(alpha: 0.15),
                    width: 1.5,
                  ),
                ),
                child: done
                    ? Icon(Icons.check_rounded,
                        color: AppColors.scanMint, size: 9)
                    : active
                        ? Icon(Icons.circle,
                            color: AppColors.scanCyan, size: 6)
                        : null,
              ),
              const SizedBox(width: 8),
              Text(
                _steps[i],
                style: TextStyle(
                  fontSize: 12,
                  color: done
                      ? AppColors.scanMint.withValues(alpha: 0.8)
                      : active
                          ? Colors.white.withValues(alpha: 0.9)
                          : Colors.white.withValues(alpha: 0.25),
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
        ..color = color.withValues(alpha: 0.3)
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
      ..color = AppColors.scanLineBlue.withValues(alpha: 0.6)
      ..style = PaintingStyle.fill;

    final highlightPaint = Paint()
      ..color = AppColors.primary.withValues(alpha: 0.4 + scanProgress * 0.4)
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
          ..color = AppColors.primary.withValues(alpha: scanProgress)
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
              style: GoogleFonts.urbanist(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: context.screenColors.text1),
            ),
            GestureDetector(
              onTap: () {},
              child: Text(
                'See all',
                style: GoogleFonts.urbanist(
                    fontSize: 13, color: AppColors.scanLineBlue),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
                child: _buildStatCard(context, Icons.bar_chart_rounded, '50.0K')),
            const SizedBox(width: 10),
            Expanded(
                child: _buildStatCard(context,
                    Icons.calendar_today_rounded, '53.8K')),
            const SizedBox(width: 10),
            Expanded(
                child:
                    _buildStatCard(context, Icons.trending_up_rounded, '3.2%')),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(BuildContext context, IconData icon, String value) {
    const iconColor = AppColors.scanIconBlue;
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: context.screenColors.surface,
        borderRadius: AppRadius.mdRadius,
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.07), blurRadius: 10, offset: const Offset(0, 3)),
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 4, offset: const Offset(0, 1)),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.1),
                borderRadius: AppRadius.xsRadius),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(height: 6),
          Text(value,
              style: GoogleFonts.urbanist(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: context.screenColors.text1)),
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
          style: GoogleFonts.urbanist(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: context.screenColors.text1),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _buildBodyCard(context, isAfter: false)),
            const SizedBox(width: 10),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: context.screenColors.surface,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2))
                ],
              ),
              child: Icon(Icons.arrow_forward,
                  color: AppColors.scanIconBlue, size: 18),
            ),
            const SizedBox(width: 10),
            Expanded(child: _buildBodyCard(context, isAfter: true)),
          ],
        ),
      ],
    );
  }

  Widget _buildBodyCard(BuildContext context, {required bool isAfter}) {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        color: AppColors.scanCardSurface,
        borderRadius: AppRadius.mdRadius,
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 10, offset: const Offset(0, 4)),
          BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 4, offset: const Offset(0, 1)),
        ],
      ),
      child: ClipRRect(
        borderRadius: AppRadius.mdRadius,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.scanCardSurface, const Color(0xFF1A2332)],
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
                    color: Colors.white.withValues(alpha: 0.6),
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
      ..color = AppColors.scanLineBlue.withValues(alpha: 0.7)
      ..style = PaintingStyle.fill;

    final spinePaint = Paint()
      ..color = isAfter
          ? AppColors.scanProgressActive.withValues(alpha: 0.85)
          : AppColors.scanLineBlue.withValues(alpha: 0.5)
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
=======
// lib/features/progress/presentation/pages/progress_tracking_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../shared/widgets/navigation/main_shell.dart';

import 'package:finalproject/features/scan/presentation/pages/camera_view_screen.dart';
import 'package:finalproject/features/scan/presentation/pages/posture_services.dart';

// ─── Colors ───────────────────────────────────────────────
const _kPrimary       = Color(0xFF1976D2);
const _kAccent        = Color(0xFF00BCD4);
const _kGreen         = Color(0xFF26A69A);
const _kRed           = Color(0xFFEF5350);
const _kOrange        = Color(0xFFFF7043);
const _kAmber         = Color(0xFFFFA000);
const _kGray          = Color(0xFF9E9E9E);
const _kBg            = Color(0xFFF0F4F8);
const _kTextPrimary   = Color(0xFF1A1A2E);
const _kTextSecondary = Color(0xFF9E9E9E);
const _kCardBg        = Colors.white;
const _kCardShadow    = Color(0x0A000000);

// ─── Models ───────────────────────────────────────────────
enum TimePeriod { oneMonth, threeMonths, sixMonths, oneYear }

extension TimePeriodLabel on TimePeriod {
  String get label {
    switch (this) {
      case TimePeriod.oneMonth:    return '1 Month';
      case TimePeriod.threeMonths: return '3 Months';
      case TimePeriod.sixMonths:   return '6 Months';
      case TimePeriod.oneYear:     return '1 Year';
    }
  }
}

class ScanHistoryItem {
  final String title;
  final String date;
  final int    score;
  final String trend;

  const ScanHistoryItem({
    required this.title,
    required this.date,
    required this.score,
    required this.trend,
  });
}

// ─── Model: يعكس الـ response الحقيقي من inference_camera.py ──
// Fields المتوفرة من الـ API:
//   label               → "Straight" | "Mild Kyphosis" | "Moderate Kyphosis" | "Severe Kyphosis" | "Retake Image"
//   description         → نص طبي عربي
//   detailed_report     → List<String> أسباب سريرية
//   confidence          → double (0-100) ثقة نموذج ML
//   posture_health_score→ double (0-100) صحة القوام الكلية
//   severity_score      → int نقاط الشدة الطبية
//   kyphosis_percentage → double (0-100) نسبة الحدب
//   model_probability   → { "good": double, "poor": double }
//   features            → map الميزات الخام (shoulder_ratio, neck_angle, ...)
class KyphosisAnalysis {
  final String       label;               // التشخيص النهائي
  final String       description;         // وصف طبي
  final List<String> detailedReport;      // أسباب سريرية
  final double       confidence;          // ثقة ML %
  final double       postureHealthScore;  // صحة القوام الكلية /100
  final int          severityScore;       // نقاط الشدة الطبية
  final double       kyphosisPercentage;  // نسبة الحدب %
  final double       modelProbGood;       // احتمال وضعية جيدة
  final double       modelProbPoor;       // احتمال وضعية سيئة
  final Map<String, dynamic> features;   // الميزات الخام

  // ─── مشتقات محسوبة من بيانات الـ API (ليست قيم ثابتة) ─
  bool get needsDoctorVisit =>
      label == 'Severe Kyphosis' || label == 'Moderate Kyphosis';

  String get severity {
    switch (label) {
      case 'Straight':         return 'Normal';
      case 'Mild Kyphosis':    return 'Mild';
      case 'Moderate Kyphosis':return 'Moderate';
      case 'Severe Kyphosis':  return 'Severe';
      default:                 return 'Unknown';
    }
  }

  String get riskLevel {
    if (severityScore >= 10)      return 'High';
    if (severityScore >= 5)       return 'Medium';
    return 'Low';
  }

  // زاوية الحدب التقريبية من trunk_angle الخام (إذا توفر) أو من kyphosis_percentage
  double get kyphosisAngle {
    final trunk = features['trunk_angle'];
    if (trunk != null && trunk is num && !trunk.isNaN) {
      return (180.0 - trunk.toDouble()).clamp(0.0, 90.0);
    }
    // احتياط: نحوّل النسبة لزاوية تقريبية (نسبة الـ API هي قيمة طبية 0-100)
    return (kyphosisPercentage * 0.6).clamp(0.0, 90.0);
  }

  // تماثل الكتفين من الـ features المباشرة
  double get shoulderSymmetryScore {
    final ratio = features['shoulder_ratio'];
    if (ratio != null && ratio is num && !ratio.isNaN) {
      return ((1.0 - ratio.toDouble().clamp(0.0, 1.0)) * 100).clamp(0.0, 100.0);
    }
    return double.nan;
  }

  // زاوية الرقبة من الـ features المباشرة
  double get neckAngle {
    final v = features['neck_angle'];
    if (v != null && v is num && !v.isNaN) return v.toDouble();
    return double.nan;
  }

  // تماثل الحوض من الـ features
  double get hipSymmetryScore {
    final v = features['hip_symmetry'];
    if (v != null && v is num && !v.isNaN) {
      return ((1.0 - v.toDouble().clamp(0.0, 1.0)) * 100).clamp(0.0, 100.0);
    }
    return double.nan;
  }

  const KyphosisAnalysis({
    required this.label,
    required this.description,
    required this.detailedReport,
    required this.confidence,
    required this.postureHealthScore,
    required this.severityScore,
    required this.kyphosisPercentage,
    required this.modelProbGood,
    required this.modelProbPoor,
    required this.features,
  });

  // ─── Factory: يقرأ الـ JSON الحقيقي من inference_camera.py ──
  factory KyphosisAnalysis.fromApiResult(Map<String, dynamic> result) {
    // detailed_report يأتي كـ List من الـ API
    final rawReport = result['detailed_report'];
    List<String> report = [];
    if (rawReport is List) {
      report = rawReport.map((e) => e.toString()).toList();
    }

    // model_probability
    final probMap = result['model_probability'] as Map<String, dynamic>? ?? {};
    final probGood = (probMap['good'] as num?)?.toDouble() ?? 0.0;
    final probPoor = (probMap['poor'] as num?)?.toDouble() ?? 0.0;

    // features الخام
    final featuresRaw = result['features'] as Map<String, dynamic>? ?? {};

    return KyphosisAnalysis(
      label:               result['label']                as String? ?? 'Unknown',
      description:         result['description']          as String? ?? '',
      detailedReport:      report,
      confidence:          (result['confidence']          as num?)?.toDouble() ?? 0.0,
      postureHealthScore:  (result['posture_health_score']as num?)?.toDouble() ?? 0.0,
      severityScore:       (result['severity_score']      as num?)?.toInt()    ?? 0,
      kyphosisPercentage:  (result['kyphosis_percentage'] as num?)?.toDouble() ?? 0.0,
      modelProbGood:       probGood,
      modelProbPoor:       probPoor,
      features:            featuresRaw,
    );
  }
}

// ─── Screen ───────────────────────────────────────────────
class ProgressTrackingScreen extends StatefulWidget {
  const ProgressTrackingScreen({super.key});

  @override
  State<ProgressTrackingScreen> createState() =>
      _ProgressTrackingScreenState();
}

class _ProgressTrackingScreenState extends State<ProgressTrackingScreen>
    with SingleTickerProviderStateMixin {
  int        _currentNavIndex = 3;
  TimePeriod _selectedPeriod  = TimePeriod.sixMonths;

  late AnimationController _fadeCtrl;
  late Animation<double>   _fadeAnim;

  bool               _isAnalyzing   = false;
  KyphosisAnalysis?  _result;
  String?            _analysisError;

  final List<ScanHistoryItem> _scanHistory = const [
    ScanHistoryItem(title: 'Full Posture Scan', date: 'Today',   score: 85, trend: 'improved'),
    ScanHistoryItem(title: 'Full Posture Scan', date: '2 weeks', score: 80, trend: 'stable'),
    ScanHistoryItem(title: 'Side View Scan',    date: '1 month', score: 75, trend: 'improved'),
  ];

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(duration: const Duration(milliseconds: 600), vsync: this);
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeIn);
    _fadeCtrl.forward();

    if (PendingAnalysis.hasPending) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _runPendingAnalysis());
    }
  }

  Future<void> _runPendingAnalysis() async {
    final images = PendingAnalysis.pendingImages;
    if (images == null || images.length < 3) return;

    setState(() { _isAnalyzing = true; _analysisError = null; _result = null; });

    try {
      final postureService = PostureService();
      final raw = await postureService.sendImages(images[0], images[1], images[2]);

      if (!mounted) return;

      if (raw == null) {
        setState(() { _isAnalyzing = false; _analysisError = 'No response from server. Please try again.'; });
        return;
      }

      // ─── هل طلب الـ API إعادة التقاط؟ ─────────────────
      if (raw['label'] == 'Retake Image') {
        setState(() {
          _isAnalyzing = false;
          _analysisError = 'Could not detect pose clearly. Please retake photos in better lighting.';
        });
        PendingAnalysis.clear();
        return;
      }

      final analysis = KyphosisAnalysis.fromApiResult(raw);
      setState(() { _isAnalyzing = false; _result = analysis; });
      PendingAnalysis.clear();
      _showAnalysisCompleteDialog(analysis);

    } catch (e) {
      debugPrint('Analysis error: $e');
      if (mounted) setState(() { _isAnalyzing = false; _analysisError = 'Failed to analyze: ${e.toString()}'; });
    }
  }

  // ─── Alert أنيق بعد اكتمال التحليل ──────────────────────
  void _showAnalysisCompleteDialog(KyphosisAnalysis r) {
    final Color col = _severityColor(r.severity);

    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black54,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 480),
          curve: Curves.elasticOut,
          builder: (_, v, child) => Transform.scale(scale: v, child: child),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [BoxShadow(color: col.withOpacity(0.25), blurRadius: 40, offset: const Offset(0, 16))],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ─── Header ──────────────────────────────
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 28),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [col.withOpacity(0.15), col.withOpacity(0.04)],
                      begin: Alignment.topCenter, end: Alignment.bottomCenter,
                    ),
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                  ),
                  child: Column(
                    children: [
                      Stack(alignment: Alignment.center, children: [
                        Container(width: 80, height: 80,
                            decoration: BoxDecoration(shape: BoxShape.circle, color: col.withOpacity(0.12))),
                        Container(width: 60, height: 60,
                            decoration: BoxDecoration(shape: BoxShape.circle, color: col.withOpacity(0.2))),
                        Icon(Icons.analytics_rounded, size: 34, color: col),
                      ]),
                      const SizedBox(height: 14),
                      const Text('Analysis Complete!',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: _kTextPrimary)),
                      const SizedBox(height: 5),
                      Text('Your posture results are ready',
                          style: TextStyle(fontSize: 13, color: Colors.grey[500])),
                    ],
                  ),
                ),

                // ─── Stats Row ───────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                  child: Column(
                    children: [
                      Row(children: [
                        Expanded(child: _dialogStat(
                          label: 'Kyphosis',
                          value: '${r.kyphosisPercentage.toStringAsFixed(1)}%',
                          icon: Icons.rotate_right_rounded, color: col,
                        )),
                        const SizedBox(width: 12),
                        Expanded(child: _dialogStat(
                          label: 'Health Score',
                          value: '${r.postureHealthScore.toStringAsFixed(1)}/100',
                          icon: Icons.monitor_heart_rounded, color: _kPrimary,
                        )),
                      ]),
                      const SizedBox(height: 12),
                      Row(children: [
                        Expanded(child: _dialogStat(
                          label: 'AI Confidence',
                          value: '${r.confidence.toStringAsFixed(1)}%',
                          icon: Icons.verified_rounded, color: _kGreen,
                        )),
                        const SizedBox(width: 12),
                        Expanded(child: _dialogStat(
                          label: 'Severity',
                          value: r.severity,
                          icon: Icons.warning_amber_rounded, color: col,
                        )),
                      ]),
                      const SizedBox(height: 12),

                      // ─── Doctor / Exercise Badge ──────
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: r.needsDoctorVisit ? Colors.red[50] : Colors.green[50],
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: r.needsDoctorVisit ? Colors.red[200]! : Colors.green[200]!),
                        ),
                        child: Row(children: [
                          Icon(
                            r.needsDoctorVisit ? Icons.local_hospital_rounded : Icons.fitness_center_rounded,
                            color: r.needsDoctorVisit ? Colors.red[600] : Colors.green[600], size: 22,
                          ),
                          const SizedBox(width: 10),
                          Expanded(child: Text(
                            r.needsDoctorVisit
                                ? 'A specialist visit is recommended'
                                : 'Corrective exercises are sufficient',
                            style: TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w600,
                              color: r.needsDoctorVisit ? Colors.red[700] : Colors.green[700],
                            ),
                          )),
                        ]),
                      ),
                    ],
                  ),
                ),

                // ─── Button ──────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(ctx),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: col, foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        elevation: 0,
                      ),
                      child: const Text('View Full Report',
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _dialogStat({required String label, required String value, required IconData icon, required Color color}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(14)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 5),
          Text(label, style: TextStyle(fontSize: 10, color: Colors.grey[600])),
        ]),
        const SizedBox(height: 5),
        Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
      ]),
    );
  }

  // ─── القسم الديناميكي الكامل (كل القيم من الـ API) ──────
  Widget _buildDynamicResultSection() {
    final r = _result!;
    final col = _severityColor(r.severity);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ══ بطاقة الملخص الرئيسي ══════════════════════════
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [col.withOpacity(0.12), Colors.white],
              begin: Alignment.topLeft, end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: col.withOpacity(0.3)),
            boxShadow: [BoxShadow(color: col.withOpacity(0.12), blurRadius: 16, offset: const Offset(0, 6))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Diagnosis', style: TextStyle(fontSize: 11, color: Colors.grey[500])),
                    const SizedBox(height: 4),
                    Text(r.label, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: col)),
                    const SizedBox(height: 6),
                    // الوصف الطبي القادم من الـ API مباشرة
                    Text(r.description,
                        style: TextStyle(fontSize: 12, color: Colors.grey[600], height: 1.4)),
                  ],
                )),
                const SizedBox(width: 14),
                // ─── Risk badge ──────────────────────────
                Container(
                  width: 68, height: 68,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: col.withOpacity(0.1),
                    border: Border.all(color: col, width: 2.5),
                  ),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(_riskIcon(r.riskLevel), color: col, size: 20),
                    Text(r.riskLevel, style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: col)),
                  ]),
                ),
              ]),
              const SizedBox(height: 14),
              // ─── شريط Health Score ──────────────────────
              Row(children: [
                Text('Health Score:', style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                const SizedBox(width: 8),
                Text('${r.postureHealthScore.toStringAsFixed(1)}/100',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: col)),
              ]),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: r.postureHealthScore / 100,
                  backgroundColor: Colors.grey[200],
                  valueColor: AlwaysStoppedAnimation<Color>(col),
                  minHeight: 7,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // ══ شبكة البطاقات الديناميكية ═════════════════════
        // كل قيمة هنا تأتي من الـ API أو محسوبة منه مباشرة
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 12, mainAxisSpacing: 12,
          childAspectRatio: 1.4,
          children: [
            // 1️⃣ نسبة الحدب — kyphosis_percentage من الـ API
            _dynCard(
              title: 'Kyphosis Rate',
              value: '${r.kyphosisPercentage.toStringAsFixed(1)}%',
              subtitle: r.kyphosisPercentage <= 25
                  ? 'Within normal range'
                  : r.kyphosisPercentage <= 50
                      ? 'Elevated — monitor closely'
                      : 'High — needs treatment',
              icon: Icons.rotate_right_rounded,
              color: col,
              progress: r.kyphosisPercentage / 100,
            ),

            // 2️⃣ زاوية الحدب — محسوبة من trunk_angle الخام أو من kyphosis_percentage
            _dynCard(
              title: 'Kyphosis Angle',
              value: '${r.kyphosisAngle.toStringAsFixed(1)}°',
              subtitle: r.kyphosisAngle < 20
                  ? 'Normal (<20°)'
                  : r.kyphosisAngle < 40
                      ? 'Mild (20–40°)'
                      : 'Significant (>40°)',
              icon: Icons.architecture_rounded,
              color: col,
              progress: (r.kyphosisAngle / 70).clamp(0.0, 1.0),
            ),

            // 3️⃣ شدة الحدب — severity_score من الـ API (0-16)
            _dynCard(
              title: 'Clinical Severity',
              value: '${r.severityScore}/16',
              subtitle: r.severity,
              icon: Icons.medical_information_rounded,
              color: col,
              progress: (r.severityScore / 16).clamp(0.0, 1.0),
            ),

            // 4️⃣ ثقة الذكاء الاصطناعي — confidence من الـ API
            _dynCard(
              title: 'AI Confidence',
              value: '${r.confidence.toStringAsFixed(1)}%',
              subtitle: r.confidence >= 80
                  ? 'High accuracy'
                  : r.confidence >= 60
                      ? 'Moderate accuracy'
                      : 'Low — retake advised',
              icon: Icons.verified_rounded,
              color: _kGreen,
              progress: r.confidence / 100,
            ),

            // 5️⃣ تماثل الكتفين — محسوب من shoulder_ratio الخام
            if (!r.shoulderSymmetryScore.isNaN)
              _dynCard(
                title: 'Shoulder Symmetry',
                value: '${r.shoulderSymmetryScore.toStringAsFixed(0)}%',
                subtitle: r.shoulderSymmetryScore >= 85
                    ? 'Well balanced'
                    : 'Slight imbalance',
                icon: Icons.accessibility_new_rounded,
                color: r.shoulderSymmetryScore >= 85 ? _kGreen : _kOrange,
                progress: r.shoulderSymmetryScore / 100,
              ),

            // 6️⃣ زاوية الرقبة — neck_angle الخام من features
            if (!r.neckAngle.isNaN)
              _dynCard(
                title: 'Neck Angle',
                value: '${r.neckAngle.toStringAsFixed(1)}°',
                subtitle: r.neckAngle >= 100
                    ? 'Healthy alignment'
                    : r.neckAngle >= 80
                        ? 'Mild forward head'
                        : 'Forward head posture',
                icon: Icons.self_improvement_rounded,
                color: r.neckAngle >= 100 ? _kGreen : _kOrange,
                progress: (r.neckAngle / 180).clamp(0.0, 1.0),
              ),

            // 7️⃣ تماثل الحوض — hip_symmetry الخام من features
            if (!r.hipSymmetryScore.isNaN)
              _dynCard(
                title: 'Hip Symmetry',
                value: '${r.hipSymmetryScore.toStringAsFixed(0)}%',
                subtitle: r.hipSymmetryScore >= 88
                    ? 'Pelvis balanced'
                    : 'Pelvic tilt detected',
                icon: Icons.balance_rounded,
                color: r.hipSymmetryScore >= 88 ? _kGreen : _kAmber,
                progress: r.hipSymmetryScore / 100,
              ),

            // 8️⃣ احتمال الوضعية السيئة — model_probability.poor من الـ API
            _dynCard(
              title: 'Poor Posture Risk',
              value: '${(r.modelProbPoor * 100).toStringAsFixed(1)}%',
              subtitle: r.modelProbPoor <= 0.3
                  ? 'Low risk'
                  : r.modelProbPoor <= 0.6
                      ? 'Moderate risk'
                      : 'High risk',
              icon: Icons.warning_amber_rounded,
              color: r.modelProbPoor <= 0.3 ? _kGreen : r.modelProbPoor <= 0.6 ? _kOrange : _kRed,
              progress: r.modelProbPoor,
            ),
          ],
        ),
        const SizedBox(height: 12),

        // ══ بطاقة طبيب / تمارين ═══════════════════════════
        _buildDoctorCard(r),
        const SizedBox(height: 12),

        // ══ التقرير التفصيلي من detailed_report ════════════
        if (r.detailedReport.isNotEmpty) _buildDetailedReportCard(r),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _dynCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
    required double progress,
  }) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: _kCardBg,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.08), blurRadius: 10, offset: const Offset(0, 4)),
          const BoxShadow(color: _kCardShadow, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, size: 15, color: color),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: color)),
              Text(title, style: const TextStyle(fontSize: 10, color: _kTextSecondary, fontWeight: FontWeight.w500)),
              const SizedBox(height: 5),
              ClipRRect(
                borderRadius: BorderRadius.circular(3),
                child: LinearProgressIndicator(
                  value: progress.clamp(0.0, 1.0),
                  backgroundColor: color.withOpacity(0.1),
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                  minHeight: 4,
                ),
              ),
              const SizedBox(height: 3),
              Text(subtitle, style: TextStyle(fontSize: 9, color: color.withOpacity(0.85), fontWeight: FontWeight.w500)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDoctorCard(KyphosisAnalysis r) {
    final isDr = r.needsDoctorVisit;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDr ? [const Color(0xFFFFEBEE), Colors.white] : [const Color(0xFFE8F5E9), Colors.white],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: isDr ? Colors.red[200]! : Colors.green[200]!),
        boxShadow: [BoxShadow(color: (isDr ? _kRed : _kGreen).withOpacity(0.1), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Row(children: [
        Container(
          width: 52, height: 52,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isDr ? Colors.red[100] : Colors.green[100],
          ),
          child: Icon(
            isDr ? Icons.local_hospital_rounded : Icons.fitness_center_rounded,
            color: isDr ? Colors.red[600] : Colors.green[600], size: 28,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isDr ? 'Doctor Visit Recommended' : 'Exercise Program Sufficient',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold,
                  color: isDr ? Colors.red[800] : Colors.green[800]),
            ),
            const SizedBox(height: 4),
            // السبب مبني على kyphosis_percentage وseverity_score الحقيقيين
            Text(
              isDr
                  ? 'Kyphosis ${r.kyphosisPercentage.toStringAsFixed(1)}% with severity score ${r.severityScore}/16 requires medical evaluation.'
                  : 'Kyphosis ${r.kyphosisPercentage.toStringAsFixed(1)}% can be managed with daily corrective exercises.',
              style: TextStyle(fontSize: 12, color: isDr ? Colors.red[700] : Colors.green[700], height: 1.4),
            ),
          ],
        )),
      ]),
    );
  }

  Widget _buildDetailedReportCard(KyphosisAnalysis r) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _kCardBg,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [BoxShadow(color: _kCardShadow, blurRadius: 8, offset: Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: _kPrimary.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.assignment_rounded, color: _kPrimary, size: 18),
            ),
            const SizedBox(width: 10),
            const Text('Clinical Report', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: _kTextPrimary)),
          ]),
          const SizedBox(height: 14),
          // ─── هذه البيانات كلها قادمة من detailed_report في الـ API ─
          ...r.detailedReport.asMap().entries.map((e) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 24, height: 24,
                  decoration: BoxDecoration(color: _kPrimary.withOpacity(0.12), shape: BoxShape.circle),
                  child: Center(child: Text('${e.key + 1}',
                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: _kPrimary))),
                ),
                const SizedBox(width: 10),
                Expanded(child: Text(e.value,
                    style: const TextStyle(fontSize: 13, color: _kTextPrimary, height: 1.5))),
              ],
            ),
          )),
        ],
      ),
    );
  }

  // ─── Helpers ──────────────────────────────────────────────
  Color _severityColor(String severity) {
    switch (severity) {
      case 'Severe':   return _kRed;
      case 'Moderate': return _kOrange;
      case 'Mild':     return _kAmber;
      default:         return _kGreen;
    }
  }

  IconData _riskIcon(String risk) {
    switch (risk) {
      case 'High':   return Icons.warning_rounded;
      case 'Medium': return Icons.info_rounded;
      default:       return Icons.check_circle_rounded;
    }
  }
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8

  @override
  void dispose() { _fadeCtrl.dispose(); super.dispose(); }

  // ─── Build ────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.screenColors.surface,
        borderRadius: AppRadius.mdRadius,
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.07), blurRadius: 10, offset: const Offset(0, 3)),
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 4, offset: const Offset(0, 1)),
        ],
      ),
      child: Center(
        child: Text(
          'PostureChartWidget\n(Placeholder)',
          textAlign: TextAlign.center,
          style: TextStyle(color: context.screenColors.text2, fontWeight: FontWeight.bold),
=======
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ));

    return Scaffold(
      backgroundColor: _kBg,
      body: FadeTransition(
        opacity: _fadeAnim,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            _buildAppBar(),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  const SizedBox(height: 16),
                  if (_isAnalyzing) _buildAnalyzingCard(),
                  if (_analysisError != null) _buildErrorCard(),

                  if (_result != null)
                    _buildDynamicResultSection()
                  else ...[
                    const SizedBox(height: 8),
                    _buildScoreCard(),
                    const SizedBox(height: 16),
                    _buildTimePeriodSelector(),
                    const SizedBox(height: 16),
                    _buildProgressChart(),
                    const SizedBox(height: 16),
                  ],

                  _buildScanHistory(),
                  const SizedBox(height: 16),
                  _buildExerciseRecommendations(),
                  const SizedBox(height: 80),
                ]),
              ),
            ),
          ],
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
        ),
      ),
    );
  }
<<<<<<< HEAD
}

// ════════════════════════════════════════════════════════════════════════════
// MAIN SCREEN
// ════════════════════════════════════════════════════════════════════════════
class ProgressTrackingScreen extends BasePageStateful {
  final bool autoOpenCamera;

  const ProgressTrackingScreen({super.key, this.autoOpenCamera = false});

  @override
  bool get useBackgroundGradient => false;
  @override
  bool get usePageAnimation => false;
  @override
  bool get useSafeArea => false;

  @override
  State<ProgressTrackingScreen> createState() =>
      _ProgressTrackingScreenState();
}

class _ProgressTrackingScreenState extends BasePageState<ProgressTrackingScreen> {
  String _selectedRange = '6M';
  bool _showCamera = false;
  List<ScanResult> _scanResults = List.from(_scanHistory);
  int _overallScore = 85;

  @override
  void initState() {
    super.initState();
    if (widget.autoOpenCamera) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _openCamera());
    }
  }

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
        backgroundColor: context.screenColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
            borderRadius: AppRadius.smRadius),
        margin: const EdgeInsets.all(16),
=======

  Widget _buildAnalyzingCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.blue[200]!),
        boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.08), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Row(children: [
        SizedBox(width: 36, height: 36,
            child: CircularProgressIndicator(strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.blue[600]!))),
        const SizedBox(width: 16),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Analyzing Your Posture...', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.blue[800])),
          const SizedBox(height: 4),
          Text('AI is processing your photos. This may take a moment.',
              style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        ])),
      ]),
    );
  }

  Widget _buildErrorCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red[50], borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.red[200]!),
      ),
      child: Row(children: [
        Icon(Icons.error_outline, color: Colors.red[600]),
        const SizedBox(width: 12),
        Expanded(child: Text(_analysisError ?? 'Analysis failed.', style: TextStyle(color: Colors.red[700], fontSize: 13))),
        TextButton(onPressed: _runPendingAnalysis, child: Text('Retry', style: TextStyle(color: Colors.red[700]))),
      ]),
    );
  }

  SliverAppBar _buildAppBar() {
    return SliverAppBar(
      backgroundColor: _kBg, elevation: 0, pinned: true, expandedHeight: 60,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
        title: Row(children: [
          const SizedBox(width: 4),
          const Text('Progress', style: TextStyle(color: _kTextPrimary, fontWeight: FontWeight.bold, fontSize: 20)),
          const Spacer(),
          if (_result != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                  color: _severityColor(_result!.severity), borderRadius: BorderRadius.circular(8)),
              child: Text('${_result!.severity} ✓',
                  style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
            ),
        ]),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
      ),
    );
  }

<<<<<<< HEAD
  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Progress Tracking',
            style: GoogleFonts.urbanist(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: context.screenColors.text1,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(width: 36),
        ],
      ),
    );
  }

  @override
  Widget buildBody(BuildContext context) {
    return BackgroundGradient(
      useSafeArea: false,
      child: Stack(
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
                      AppSpacing.instance.verticalMD,
                      const PostureChartWidget(),
                      AppSpacing.instance.verticalMD,
                      const BeforeAfterWidget(),
                      AppSpacing.instance.verticalMD,
                      const WeeklyStatsWidget(),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ],
            ),
          ),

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


=======
  Widget _buildScoreCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [_kPrimary, _kAccent], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: _kPrimary.withOpacity(0.35), blurRadius: 18, offset: const Offset(0, 8))],
      ),
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Overall Posture Score', style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500)),
          const SizedBox(height: 6),
          const Text('—', style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold, height: 1)),
          const Text('Scan to see your score', style: TextStyle(color: Colors.white60, fontSize: 12)),
          const SizedBox(height: 12),
          _scoreBadge('Awaiting Scan', Icons.camera_alt_rounded),
        ])),
        SizedBox(width: 90, height: 90, child: Stack(alignment: Alignment.center, children: [
          const CircularProgressIndicator(value: 0, strokeWidth: 8, backgroundColor: Colors.white24,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white)),
          const Text('?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 26)),
        ])),
      ]),
    );
  }

  Widget _scoreBadge(String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.25), borderRadius: BorderRadius.circular(20)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 14, color: Colors.white),
        const SizedBox(width: 5),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
      ]),
    );
  }

  Widget _buildTimePeriodSelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: TimePeriod.values.map((period) {
          final selected = period == _selectedPeriod;
          return GestureDetector(
            onTap: () => setState(() => _selectedPeriod = period),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: selected ? _kPrimary : _kCardBg,
                borderRadius: BorderRadius.circular(20),
                boxShadow: selected
                    ? [BoxShadow(color: _kPrimary.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 3))]
                    : [const BoxShadow(color: _kCardShadow, blurRadius: 4, offset: Offset(0, 2))],
              ),
              child: Text(period.label, style: TextStyle(
                color: selected ? Colors.white : _kTextSecondary,
                fontWeight: selected ? FontWeight.bold : FontWeight.normal, fontSize: 13,
              )),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildProgressChart() {
    final spots = [
      const FlSpot(0, 60), const FlSpot(1, 65), const FlSpot(2, 70),
      const FlSpot(3, 68), const FlSpot(4, 75), const FlSpot(5, 80), const FlSpot(6, 85),
    ];
    return Container(
      height: 200,
      padding: const EdgeInsets.fromLTRB(12, 20, 16, 12),
      decoration: BoxDecoration(
        color: _kCardBg, borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: _kCardShadow, blurRadius: 8, offset: Offset(0, 3))],
      ),
      child: LineChart(LineChartData(
        gridData: FlGridData(show: true, drawVerticalLine: false, horizontalInterval: 20,
            getDrawingHorizontalLine: (_) => FlLine(color: Colors.grey.shade100, strokeWidth: 1)),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, interval: 20, reservedSize: 32,
              getTitlesWidget: (v, _) => Text('${v.toInt()}', style: const TextStyle(fontSize: 10, color: _kTextSecondary)))),
          bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, interval: 1,
              getTitlesWidget: (v, _) {
                const labels = ['Jan','Feb','Mar','Apr','May','Jun','Jul'];
                final i = v.toInt();
                if (i < 0 || i >= labels.length) return const SizedBox();
                return Text(labels[i], style: const TextStyle(fontSize: 10, color: _kTextSecondary));
              })),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: false),
        minY: 40, maxY: 100,
        lineBarsData: [LineChartBarData(
          spots: spots, isCurved: true,
          gradient: const LinearGradient(colors: [_kPrimary, _kAccent]),
          barWidth: 3, dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(show: true, gradient: LinearGradient(
            colors: [_kPrimary.withOpacity(0.2), _kAccent.withOpacity(0.0)],
            begin: Alignment.topCenter, end: Alignment.bottomCenter,
          )),
        )],
      )),
    );
  }

  Widget _buildScanHistory() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Scan History', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        ..._scanHistory.map(_buildScanHistoryItem),
      ],
    );
  }

  Widget _buildScanHistoryItem(ScanHistoryItem item) {
    final trendColor = item.trend == 'improved' ? _kGreen : item.trend == 'declined' ? _kRed : _kGray;
    final trendIcon  = item.trend == 'improved' ? Icons.trending_up : item.trend == 'declined' ? Icons.trending_down : Icons.trending_flat;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: _kCardBg, borderRadius: BorderRadius.circular(14),
          boxShadow: const [BoxShadow(color: _kCardShadow, blurRadius: 6, offset: Offset(0, 2))]),
      child: Row(children: [
        Container(width: 42, height: 42,
            decoration: BoxDecoration(color: _kPrimary.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.document_scanner_rounded, color: _kPrimary, size: 22)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(item.title, style: const TextStyle(color: _kTextPrimary, fontWeight: FontWeight.w600, fontSize: 13)),
          Text(item.date, style: const TextStyle(color: _kTextSecondary, fontSize: 11)),
        ])),
        Row(children: [
          Text('${item.score}', style: const TextStyle(color: _kTextPrimary, fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(width: 6),
          Icon(trendIcon, color: trendColor, size: 18),
        ]),
      ]),
    );
  }

  Widget _buildExerciseRecommendations() {
    final exercises = _result != null
        ? _dynamicExercises(_result!.severity)
        : _defaultExercises();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Recommended Exercises', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        ...exercises.map((e) => Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: _kCardBg, borderRadius: BorderRadius.circular(14),
              boxShadow: const [BoxShadow(color: _kCardShadow, blurRadius: 6, offset: Offset(0, 2))]),
          child: Row(children: [
            Container(width: 42, height: 42,
                decoration: BoxDecoration(color: _kAccent.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
                child: Icon(e['icon'] as IconData, color: _kAccent, size: 22)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(e['title'] as String, style: const TextStyle(color: _kTextPrimary, fontWeight: FontWeight.w600, fontSize: 13)),
              if (e['desc'] != null)
                Text(e['desc'] as String, style: const TextStyle(color: _kTextSecondary, fontSize: 11)),
            ])),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: _kAccent.withOpacity(0.12), borderRadius: BorderRadius.circular(20)),
              child: Text(e['duration'] as String,
                  style: const TextStyle(color: _kAccent, fontSize: 12, fontWeight: FontWeight.w600)),
            ),
          ]),
        )),
      ],
    );
  }

  List<Map<String, dynamic>> _dynamicExercises(String severity) {
    if (severity == 'Severe' || severity == 'Moderate') {
      return [
        {'icon': Icons.self_improvement,    'title': 'Thoracic Extension Stretch', 'desc': 'Supervised by physiotherapist', 'duration': '10 min'},
        {'icon': Icons.fitness_center,      'title': 'Deep Core Activation',        'desc': 'Foundation for spinal support',  'duration': '15 min'},
        {'icon': Icons.accessibility_new,   'title': 'Scapular Retraction',         'desc': 'Strengthens upper back',         'duration': '12 min'},
        {'icon': Icons.air_rounded,         'title': 'Breathing Exercises',         'desc': 'Improves chest expansion',       'duration': '8 min'},
      ];
    }
    return [
      {'icon': Icons.self_improvement,  'title': 'Posture Correction', 'desc': 'Daily standing posture training', 'duration': '15 min'},
      {'icon': Icons.fitness_center,    'title': 'Core Strengthening',  'desc': 'Plank & back extensions',        'duration': '20 min'},
      {'icon': Icons.accessibility_new, 'title': 'Flexibility Routine', 'desc': 'Chest & shoulder opening',       'duration': '10 min'},
    ];
  }

  List<Map<String, dynamic>> _defaultExercises() => [
    {'icon': Icons.self_improvement,  'title': 'Posture Correction', 'desc': null, 'duration': '15 min'},
    {'icon': Icons.fitness_center,    'title': 'Core Strengthening',  'desc': null, 'duration': '20 min'},
    {'icon': Icons.accessibility_new, 'title': 'Flexibility Routine', 'desc': null, 'duration': '10 min'},
  ];
}
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
