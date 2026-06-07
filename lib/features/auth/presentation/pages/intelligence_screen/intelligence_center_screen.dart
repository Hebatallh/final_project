// lib/features/admin/presentation/pages/intelligence_center_screen.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:shimmer/shimmer.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/shared/widgets/pages/base_page.dart';

import '../../controller/dashboard_sate_controller.dart';
import 'animated_stat_card.dart';

// ─── Colors ────────────────────────────────────────────────
const kPrimary       = Color(0xFF1976D2);
const kAccent        = AppColors.gradTeal;
const kBg            = Color(0xFFF0F4F8);
const kRed           = Color(0xFFEF5350);
const kGreen         = Color(0xFF26A69A);
const kGradientStart = AppColors.intelGradStart;
const kGradientEnd   = AppColors.gradTeal;
const kCardShadow    = Color(0x0D000000);
const kTextPrimary   = AppColors.scanCardSurface;
const kTextSecondary = AppColors.scanGrey500;

// ─── Model ────────────────────────────────────────────────
class ClinicStats {
  final int    activeUsers;
  final int    scansToday;
  final double aiAccuracy;
  final int    flaggedCases;
  final double activeUsersDelta;
  final double scansTodayDelta;
  final double aiAccuracyDelta;
  final double flaggedCasesDelta;
  final int    globalCountries;
  final int    totalScans;

  const ClinicStats({
    required this.activeUsers,
    required this.scansToday,
    required this.aiAccuracy,
    required this.flaggedCases,
    required this.activeUsersDelta,
    required this.scansTodayDelta,
    required this.aiAccuracyDelta,
    required this.flaggedCasesDelta,
    required this.globalCountries,
    required this.totalScans,
  });

  factory ClinicStats.fromFirestore(Map<String, dynamic> data) {
    return ClinicStats(
      activeUsers:       (data['activeUsers']       ?? 0) as int,
      scansToday:        (data['scansToday']        ?? 0) as int,
      aiAccuracy:        (data['aiAccuracy']        ?? 0).toDouble(),
      flaggedCases:      (data['flaggedCases']      ?? 0) as int,
      activeUsersDelta:  (data['activeUsersDelta']  ?? 0).toDouble(),
      scansTodayDelta:   (data['scansTodayDelta']   ?? 0).toDouble(),
      aiAccuracyDelta:   (data['aiAccuracyDelta']   ?? 0).toDouble(),
      flaggedCasesDelta: (data['flaggedCasesDelta'] ?? 0).toDouble(),
      globalCountries:   (data['globalCountries']   ?? 0) as int,
      totalScans:        (data['totalScans']        ?? 0) as int,
    );
  }

  factory ClinicStats.demo() => const ClinicStats(
        activeUsers:       48200,
        scansToday:        3410,
        aiAccuracy:        97.4,
        flaggedCases:      126,
        activeUsersDelta:  12.0,
        scansTodayDelta:   8.0,
        aiAccuracyDelta:   1.2,
        flaggedCasesDelta: -5.0,
        globalCountries:   42,
        totalScans:        1200000,
      );
}

// ─── Helper: format numbers ───────────────────────────────
String formatNumber(int n) {
  if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
  if (n >= 1000)    return '${(n / 1000).toStringAsFixed(1)}K';
  return n.toString();
}

// ─── Screen ────────────────────────────────────────────────
class IntelligenceCenterScreen extends BasePageStateful {
  const IntelligenceCenterScreen({super.key});

  @override
  bool get useBackgroundGradient => false;
  @override
  bool get useSafeArea => false;
  @override
  bool get usePageAnimation => true;

  @override
  State<IntelligenceCenterScreen> createState() =>
      _IntelligenceCenterScreenState();
}

class _IntelligenceCenterScreenState
    extends BasePageState<IntelligenceCenterScreen> {
  final DashboardStateController _diffController =
      DashboardStateController();
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<DocumentSnapshot>> getScanActivityStream() {
    return _db
        .collection('scan_activity')
        .orderBy('date', descending: true)
        .limit(7)
        .snapshots()
        .map((s) => s.docs);
  }

  @override
  void dispose() {
    _diffController.dispose();
    super.dispose();
  }

  @override
  Widget buildBody(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: StreamBuilder<DocumentSnapshot>(
              stream: _db
                  .collection('clinic_stats')
                  .doc('overview')
                  .snapshots(),
              builder: (context, snap) {
                final stats = snap.hasData && snap.data!.exists
                    ? ClinicStats.fromFirestore(
                        snap.data!.data() as Map<String, dynamic>)
                    : ClinicStats.demo();

                final isLoading =
                    snap.connectionState == ConnectionState.waiting;

                _diffController.update(DashboardDiff(
                  scansToday:      stats.scansToday,
                  flaggedCases:    stats.flaggedCases,
                  aiAccuracy:      stats.aiAccuracy,
                  totalScans:      stats.totalScans,
                  globalCountries: stats.globalCountries,
                ));

                return RefreshIndicator(
                  onRefresh: () async {},
                  color: kPrimary,
                  child: ListView(
                    padding:
                        const EdgeInsets.fromLTRB(16, 8, 16, 32),
                    children: [
                      _buildStatsGrid(stats, isLoading),
                      const SizedBox(height: 14),
                      _buildActivityCard(),
                      const SizedBox(height: 14),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: _buildConditionsCard()),
                          const SizedBox(width: 12),
                          Expanded(child: _buildRegionsCard()),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _buildInsightsSection(),
                      const SizedBox(height: 14),
                      _buildGlobalBanner(stats),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ─── Header ──────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      color: kBg,
      child: Row(
        children: [
          // زر الرجوع
          GestureDetector(
            onTap: () => Navigator.of(context).maybePop(),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                  color: AppColors.surface,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded,
                  size: 16, color: kTextPrimary),
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Clinic Overview',
                style: TextStyle(
                  fontSize: 11,
                  color: kTextSecondary,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.3,
                ),
              ),
              const Text(
                'Intelligence Center',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: kTextPrimary,
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── Stats Grid ───────────────────────────────────────────
  Widget _buildStatsGrid(ClinicStats stats, bool isLoading) {
    final cards = [
      {
        'label':          'Active Users',
        'value':          stats.activeUsers,
        'formattedValue': formatNumber(stats.activeUsers),
        'icon':           Icons.people_alt_outlined,
        'color':          kPrimary,
        'isUpdated':      false,
        'delta':          stats.activeUsersDelta.toInt(),
      },
      {
        'label':          'Scans Today',
        'value':          stats.scansToday,
        'formattedValue': stats.scansToday.toString(),
        'icon':           Icons.show_chart_rounded,
        'color':          kAccent,
        'isUpdated':      _diffController.scansUpdated(),
        'delta':          _diffController.scansDelta != 0
            ? _diffController.scansDelta
            : stats.scansTodayDelta.toInt(),
      },
      {
        'label':          'AI Accuracy',
        'value':          stats.aiAccuracy.toInt(),
        'formattedValue': '${stats.aiAccuracy.toStringAsFixed(1)}%',
        'icon':           Icons.sync_alt_rounded,
        'color':          kPrimary,
        'isUpdated':      _diffController.accuracyUpdated(),
        'delta':          _diffController.accuracyDelta != 0
            ? _diffController.accuracyDelta.toInt()
            : stats.aiAccuracyDelta.toInt(),
      },
      {
        'label':          'Flagged Cases',
        'value':          stats.flaggedCases,
        'formattedValue': stats.flaggedCases.toString(),
        'icon':           Icons.shield_outlined,
        'color':          kRed,
        'isUpdated':      _diffController.flaggedUpdated(),
        'delta':          _diffController.flaggedDelta != 0
            ? _diffController.flaggedDelta
            : stats.flaggedCasesDelta.toInt(),
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: cards.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount:    2,
        mainAxisSpacing:   12,
        crossAxisSpacing:  12,
        childAspectRatio:  1.35,
      ),
      itemBuilder: (context, i) {
        final c = cards[i];
        if (isLoading) return const _ShimmerCard();

        return AnimatedStatCard(
          title:          c['label'] as String,
          value:          c['value'] as int,
          formattedValue: c['formattedValue'] as String?,
          delta:          c['delta'] as int?,
          isUpdated:      c['isUpdated'] as bool,
          baseColor:      c['color'] as Color,
          icon:           c['icon'] as IconData,
        );
      },
    );
  }

  // ─── Scan Activity Chart ──────────────────────────────────
  Widget _buildActivityCard() {
    return StreamBuilder<List<DocumentSnapshot>>(
      stream: getScanActivityStream(),
      builder: (context, snap) {
        final docs = snap.data ?? [];

        final sortedDocs = docs.toList()
          ..sort((a, b) {
            final dateA =
                (a.data() as Map<String, dynamic>)['date'] as String;
            final dateB =
                (b.data() as Map<String, dynamic>)['date'] as String;
            return dateA.compareTo(dateB);
          });

        final spots = <FlSpot>[];
        for (int i = 0; i < sortedDocs.length; i++) {
          final d = sortedDocs[i].data() as Map<String, dynamic>;
          spots.add(FlSpot(i.toDouble(), (d['count'] ?? 0).toDouble()));
        }

        String growthText = '';
        if (sortedDocs.length >= 2) {
          final last =
              sortedDocs.last.data() as Map<String, dynamic>;
          final secondLast =
              sortedDocs[sortedDocs.length - 2].data()
                  as Map<String, dynamic>;
          final lastCount       = (last['count']       ?? 0) as num;
          final secondLastCount = (secondLast['count'] ?? 0) as num;
          if (secondLastCount > 0) {
            final growth =
                ((lastCount - secondLastCount) / secondLastCount) * 100;
            growthText =
                '${growth >= 0 ? '+' : ''}${growth.toStringAsFixed(0)}%';
          }
        }

        // Demo spots if no data
        final displaySpots = spots.isEmpty
            ? [
                const FlSpot(0, 120),
                const FlSpot(1, 200),
                const FlSpot(2, 160),
                const FlSpot(3, 280),
                const FlSpot(4, 220),
                const FlSpot(5, 310),
                const FlSpot(6, 260),
              ]
            : spots;

        const dayLabels = ['Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun', 'Mon'];

        return _CardShell(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Scan Activity',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: kTextPrimary,
                        ),
                      ),
                      Text(
                        'Last 7 days',
                        style: TextStyle(
                          fontSize: 11,
                          color: kTextSecondary,
                        ),
                      ),
                    ],
                  ),
                  if (growthText.isNotEmpty)
                    _GrowthBadge(
                      text: growthText,
                      positive: growthText.startsWith('+'),
                    ),
                ],
              ),
              const SizedBox(height: 18),
              SizedBox(
                height: 120,
                child: LineChart(
                  LineChartData(
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: 100,
                      getDrawingHorizontalLine: (v) => FlLine(
                        color: Colors.grey.withOpacity(0.08),
                        strokeWidth: 1,
                      ),
                    ),
                    titlesData: FlTitlesData(
                      leftTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            final idx = value.toInt();
                            if (sortedDocs.isNotEmpty) {
                              if (idx < 0 || idx >= sortedDocs.length)
                                return const SizedBox();
                              final date = (sortedDocs[idx].data()
                                  as Map<String, dynamic>)['date'] as String;
                              final day = DateTime.parse(date).weekday;
                              const days = [
                                'Mon','Tue','Wed','Thu','Fri','Sat','Sun'
                              ];
                              return Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Text(days[day - 1],
                                    style: const TextStyle(
                                        fontSize: 10,
                                        color: kTextSecondary)),
                              );
                            }
                            if (idx < 0 || idx >= dayLabels.length)
                              return const SizedBox();
                            return Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(dayLabels[idx],
                                  style: const TextStyle(
                                      fontSize: 10, color: kTextSecondary)),
                            );
                          },
                          reservedSize: 22,
                        ),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    lineBarsData: [
                      LineChartBarData(
                        spots:    displaySpots,
                        isCurved: true,
                        color:    kPrimary,
                        barWidth: 2.5,
                        dotData:  const FlDotData(show: false),
                        belowBarData: BarAreaData(
                          show: true,
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end:   Alignment.bottomCenter,
                            colors: [
                              kPrimary.withOpacity(0.15),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ─── Conditions Card ──────────────────────────────────────
  Widget _buildConditionsCard() {
    final today = DateTime.now().toString().split(' ')[0];

    return StreamBuilder<DocumentSnapshot>(
      stream: _db.collection('conditions_daily').doc(today).snapshots(),
      builder: (context, snap) {
        final data =
            snap.data?.data() as Map<String, dynamic>? ?? {};
        final normal = (data['normal'] ?? 62).toDouble();
        final mild   = (data['mild']   ?? 24).toDouble();
        final severe = (data['severe'] ?? 14).toDouble();
        final total  = normal + mild + severe;

        return _CardShell(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Conditions',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: kTextPrimary,
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 90,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    PieChart(
                      PieChartData(
                        sectionsSpace:    0,
                        centerSpaceRadius: 38,
                        sections: [
                          PieChartSectionData(
                            value:     normal,
                            color:     kPrimary,
                            radius:    18,
                            showTitle: false,
                          ),
                          PieChartSectionData(
                            value:     mild,
                            color:     kAccent,
                            radius:    16,
                            showTitle: false,
                          ),
                          PieChartSectionData(
                            value:     severe,
                            color:     kRed,
                            radius:    14,
                            showTitle: false,
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '${(normal / total * 100).toStringAsFixed(0)}%',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: kPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              _LegendRow(
                items: [
                  _LegendData(
                      color: kPrimary,
                      label: 'Normal',
                      value:
                          '${(normal / total * 100).toStringAsFixed(0)}%'),
                  _LegendData(
                      color: kAccent,
                      label: 'Mild',
                      value:
                          '${(mild / total * 100).toStringAsFixed(0)}%'),
                  _LegendData(
                      color: kRed,
                      label: 'Severe',
                      value:
                          '${(severe / total * 100).toStringAsFixed(0)}%'),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // ─── Regions Card ──────────────────────────────────────────
  Widget _buildRegionsCard() {
    return StreamBuilder<DocumentSnapshot>(
      stream: _db.collection('regions').doc('distribution').snapshots(),
      builder: (context, snap) {
        final data =
            snap.data?.data() as Map<String, dynamic>? ??
                {'NA': 320, 'EU': 410, 'ASIA': 480, 'LATAM': 180};

        final keys    = data.keys.toList();
        final maxVal  = data.values
            .map((e) => (e as num).toDouble())
            .reduce((a, b) => a > b ? a : b);

        return _CardShell(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'By Region',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: kTextPrimary,
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 90,
                child: BarChart(
                  BarChartData(
                    alignment:   BarChartAlignment.spaceAround,
                    maxY:        maxVal * 1.3,
                    gridData:    const FlGridData(show: false),
                    borderData:  FlBorderData(show: false),
                    titlesData: FlTitlesData(
                      leftTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 22,
                          getTitlesWidget: (value, meta) {
                            final idx = value.toInt();
                            if (idx < 0 || idx >= keys.length)
                              return const SizedBox();
                            return Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(
                                keys[idx],
                                style: const TextStyle(
                                    fontSize: 9, color: kTextSecondary),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    barGroups: List.generate(keys.length, (i) {
                      return BarChartGroupData(
                        x: i,
                        barRods: [
                          BarChartRodData(
                            toY:      (data[keys[i]] as num).toDouble(),
                            width:    16,
                            borderRadius: BorderRadius.circular(4),
                            gradient: const LinearGradient(
                              begin:  Alignment.bottomCenter,
                              end:    Alignment.topCenter,
                              colors: [kPrimary, kAccent],
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ─── AI Insights Section ──────────────────────────────────
  Widget _buildInsightsSection() {
    return StreamBuilder<QuerySnapshot>(
      stream: _db
          .collection('ai_insights')
          .orderBy('timestamp', descending: true)
          .limit(3)
          .snapshots(),
      builder: (context, snap) {
        final docs = snap.data?.docs ?? [];

        // Demo data
        final demoInsights = [
          {
            'title':       'Lumbar issues rising',
            'description': '18% increase in lumbar flags this week',
            'severity':    'high',
          },
          {
            'title':       'Posture model updated',
            'description': 'New v3.2 improves detection by 4%',
            'severity':    'info',
          },
          {
            'title':       'Peak scan hours',
            'description': 'Most activity between 7–9 PM',
            'severity':    'info',
          },
        ];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── رأس القسم ──────────────────────────
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: kPrimary.withOpacity(0.08),
                      borderRadius: AppRadius.xsRadius,
                    ),
                    child: const Icon(Icons.lightbulb_outline_rounded,
                        size: 16, color: kPrimary),
                  ),
                  AppSpacing.instance.horizontalSM,
                  const Text(
                    'AI Insights',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: kTextPrimary,
                    ),
                  ),
                ],
              ),
            ),

            // ─── كروت الـ insights ───────────────────
            ...( docs.isEmpty ? demoInsights : docs.map((d) =>
                d.data() as Map<String, dynamic>)).map((data) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _InsightCard(
                  title:       data['title']       ?? '',
                  description: data['description'] ?? '',
                  severity:    data['severity']    ?? 'info',
                ),
              );
            }).toList(),
          ],
        );
      },
    );
  }

  // ─── Global Banner ─────────────────────────────────────────
  Widget _buildGlobalBanner(ClinicStats stats) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [kGradientStart, kGradientEnd],
          begin: Alignment.centerLeft,
          end:   Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color:  kPrimary.withOpacity(0.3),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color:     AppColors.surface.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.language_rounded,
                color: AppColors.surface, size: 22),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Global Coverage',
                style: TextStyle(
                  color:       AppColors.pureWhite70,
                  fontSize:    11,
                  fontWeight:  FontWeight.w500,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${stats.globalCountries} Countries · ${formatNumber(stats.totalScans)} Scans',
                style: const TextStyle(
                  color:      AppColors.surface,
                  fontSize:   16,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
// ─── Helper Widgets ──────────────────────────────────────────
// ════════════════════════════════════════════════════════════

/// كرت أبيض قابل لإعادة الاستخدام
class _CardShell extends StatelessWidget {
  final Widget child;
  const _CardShell({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.mdValue),
      decoration: BoxDecoration(
        color:        AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color:      kCardShadow,
            blurRadius: 12,
            offset:     Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

/// شارة النمو (+24%)
class _GrowthBadge extends StatelessWidget {
  final String text;
  final bool   positive;
  const _GrowthBadge({required this.text, required this.positive});

  @override
  Widget build(BuildContext context) {
    final color = positive ? kGreen : kRed;
    return Text(
      text,
      style: TextStyle(
        fontSize:   14,
        fontWeight: FontWeight.w700,
        color:      color,
      ),
    );
  }
}

/// صف أسطورة مضغوط
class _LegendData {
  final Color  color;
  final String label;
  final String value;
  const _LegendData(
      {required this.color, required this.label, required this.value});
}

class _LegendRow extends StatelessWidget {
  final List<_LegendData> items;
  const _LegendRow({required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: items
          .map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  children: [
                    Container(
                      width:  8,
                      height: 8,
                      decoration: BoxDecoration(
                          color: item.color, shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      item.label,
                      style: const TextStyle(
                          fontSize: 11, color: kTextSecondary),
                    ),
                    const Spacer(),
                    Text(
                      item.value,
                      style: const TextStyle(
                        fontSize:   11,
                        fontWeight: FontWeight.w600,
                        color:      kTextPrimary,
                      ),
                    ),
                  ],
                ),
              ))
          .toList(),
    );
  }
}

/// كرت insight منفرد
class _InsightCard extends StatelessWidget {
  final String title;
  final String description;
  final String severity;

  const _InsightCard({
    required this.title,
    required this.description,
    required this.severity,
  });

  Color get _dotColor {
    switch (severity) {
      case 'high':   return kRed;
      case 'medium': return Colors.orange;
      default:       return kPrimary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color:        AppColors.surface,
        borderRadius: AppRadius.mdRadius,
        border: Border(
      left: BorderSide(
        color: _dotColor,
        width: 4,
      ),
    ),
        boxShadow: const [
          BoxShadow(
            color:      kCardShadow,
            blurRadius: 10,
            offset:     Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            width:  8,
            height: 8,
            decoration: BoxDecoration(
              color: _dotColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize:   13,
                    color:      kTextPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  description,
                  style: const TextStyle(
                      fontSize: 12, color: kTextSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ShimmerCard extends StatelessWidget {
  const _ShimmerCard();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor:      AppColors.scanGrey200,
      highlightColor: AppColors.inputBackground,
      child: Container(
        decoration: BoxDecoration(
          color:        AppColors.surface,
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }
}