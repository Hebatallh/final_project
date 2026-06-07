// ============================================================
// intelligence_center_screen.dart
// SpineAI — Intelligence Center (Clinic Overview)
// Firebase Firestore integration + real-time updates
// ============================================================
//
// DEPENDENCIES (add to pubspec.yaml):
// firebase_core: ^3.6.0
// cloud_firestore: ^5.4.4
// fl_chart: ^0.69.0
// shimmer: ^3.0.0
//
// FIRESTORE STRUCTURE:
// clinic_stats/
//   └── overview (document)
//         activeUsers: 48200
//         scansToday: 3410
//         aiAccuracy: 97.4
//         flaggedCases: 126
//         activeUsersDelta: 12
//         scansTodayDelta: 8
//         aiAccuracyDelta: 1.2
//         flaggedCasesDelta: -5
//         globalCountries: 42
//         totalScans: 1200000
//         lastUpdated: Timestamp
//
// scan_activity/ (sub-collection or top-level)
//   └── weekly (document)
//         data: [ {day:"Tue",count:120}, ... ]
//         weeklyGrowth: 24
//
// conditions/
//   └── distribution (document)
//         normal: 62
//         mild: 24
//         severe: 14
//
// regions/
//   └── distribution (document)
//         NA: 340, EU: 280, ASIA: 410, LATAM: 190
//
// ai_insights/ (collection)
//   └── {id} (documents)
//         title: "Lumbar issues rising"
//         description: "18% increase in lumbar flags this week"
//         severity: "high" | "info" | "medium"
//         timestamp: Timestamp
// ============================================================

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:shimmer/shimmer.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/shared/widgets/pages/base_page.dart';
import 'dart:math' as math;

// ─── Color Palette ───────────────────────────────────────────
const kGreen = Color(0xFF26A69A);
const kRed = Color(0xFFEF5350);
const kPrimary = AppColors.secondary;
const kAccent = AppColors.scanCyan;
const kGradientStart = AppColors.secondary;
const kGradientEnd = AppColors.scanCyan;

Color kText(BuildContext c) => Theme.of(c).brightness == Brightness.dark ? const Color(0xFFE8E8F0) : const Color(0xFF1A2332);
Color kTextLight(BuildContext c) => Theme.of(c).brightness == Brightness.dark ? const Color(0xFF9E9EBE) : const Color(0xFF8899AA);
Color kBg(BuildContext c) => Theme.of(c).brightness == Brightness.dark ? const Color(0xFF12121F) : const Color(0xFFF0F4F8);
Color kCard(BuildContext c) => Theme.of(c).brightness == Brightness.dark ? const Color(0xFF1E1E2E) : AppColors.surface;

// ─── Data Models ─────────────────────────────────────────────
class ClinicStats {
  final int activeUsers;
  final int scansToday;
  final double aiAccuracy;
  final int flaggedCases;
  final double activeUsersDelta;
  final double scansTodayDelta;
  final double aiAccuracyDelta;
  final double flaggedCasesDelta;
  final int globalCountries;
  final int totalScans;

  ClinicStats({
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
      activeUsers: (data['activeUsers'] ?? 0).toInt(),
      scansToday: (data['scansToday'] ?? 0).toInt(),
      aiAccuracy: (data['aiAccuracy'] ?? 0.0).toDouble(),
      flaggedCases: (data['flaggedCases'] ?? 0).toInt(),
      activeUsersDelta: (data['activeUsersDelta'] ?? 0.0).toDouble(),
      scansTodayDelta: (data['scansTodayDelta'] ?? 0.0).toDouble(),
      aiAccuracyDelta: (data['aiAccuracyDelta'] ?? 0.0).toDouble(),
      flaggedCasesDelta: (data['flaggedCasesDelta'] ?? 0.0).toDouble(),
      globalCountries: (data['globalCountries'] ?? 0).toInt(),
      totalScans: (data['totalScans'] ?? 0).toInt(),
    );
  }

  // Fallback demo data
  factory ClinicStats.demo() => ClinicStats(
        activeUsers: 48200,
        scansToday: 3410,
        aiAccuracy: 97.4,
        flaggedCases: 126,
        activeUsersDelta: 12,
        scansTodayDelta: 8,
        aiAccuracyDelta: 1.2,
        flaggedCasesDelta: -5,
        globalCountries: 42,
        totalScans: 1200000,
      );
}

class AiInsight {
  final String id;
  final String title;
  final String description;
  final String severity; // high | medium | info
  final DateTime timestamp;

  AiInsight({
    required this.id,
    required this.title,
    required this.description,
    required this.severity,
    required this.timestamp,
  });

  factory AiInsight.fromFirestore(String id, Map<String, dynamic> data) {
    return AiInsight(
      id: id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      severity: data['severity'] ?? 'info',
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Color get severityColor {
    switch (severity) {
      case 'high':
        return kRed;
      case 'medium':
        return Color(0xFFFFA726);
      default:
        return kPrimary;
    }
  }
}

// ─── Main Screen ─────────────────────────────────────────────
class IntelligenceCenterScreen extends BasePageStateful {
  IntelligenceCenterScreen({super.key});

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

class _IntelligenceCenterScreenState extends BasePageState<IntelligenceCenterScreen>
    with TickerProviderStateMixin {
  late AnimationController _entranceController;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Streams
  Stream<DocumentSnapshot>? _statsStream;
  Stream<DocumentSnapshot>? _activityStream;
  Stream<DocumentSnapshot>? _conditionsStream;
  Stream<DocumentSnapshot>? _regionsStream;
  Stream<QuerySnapshot>? _insightsStream;

  // Selected time range for activity chart
  String _selectedRange = '7D';
  final List<String> _ranges = ['7D', '30D', '3M', '1Y'];

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1000),
    )..forward();

    _initStreams();
  }

  void _initStreams() {
    _statsStream =
        _db.collection('clinic_stats').doc('overview').snapshots();
    _activityStream =
        _db.collection('scan_activity').doc('weekly').snapshots();
    _conditionsStream =
        _db.collection('conditions').doc('distribution').snapshots();
    _regionsStream =
        _db.collection('regions').doc('distribution').snapshots();
    _insightsStream = _db
        .collection('ai_insights')
        .orderBy('timestamp', descending: true)
        .limit(5)
        .snapshots();
  }

  @override
  void dispose() {
    _entranceController.dispose();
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
              stream: _statsStream,
              builder: (context, statsSnap) {
                final stats = statsSnap.hasData && statsSnap.data!.exists
                    ? ClinicStats.fromFirestore(
                        statsSnap.data!.data() as Map<String, dynamic>)
                    : ClinicStats.demo();
                final isLoading =
                    statsSnap.connectionState == ConnectionState.waiting;

                return RefreshIndicator(
                  color: kPrimary,
                  onRefresh: () async {
                    await Future.delayed(Duration(seconds: 1));
                  },
                  child: ListView(
                    padding: EdgeInsets.fromLTRB(16, 8, 16, 24),
                    children: [
                      // ── Stats Grid ──
                      _buildStatsGrid(stats, isLoading),
                      AppSpacing.instance.verticalMD,

                      // ── Scan Activity Chart ──
                      _buildActivityCard(),
                      AppSpacing.instance.verticalMD,

                      // ── Conditions + Region Row ──
                      Row(
                        children: [
                          Expanded(child: _buildConditionsCard()),
                          SizedBox(width: 12),
                          Expanded(child: _buildRegionsCard()),
                        ],
                      ),
                      AppSpacing.instance.verticalMD,

                      // ── NEW: Live Feed ──
                      _buildLiveFeedCard(),
                      AppSpacing.instance.verticalMD,

                      // ── AI Insights ──
                      _buildInsightsSection(),
                      AppSpacing.instance.verticalMD,

                      // ── NEW: Top Conditions Trend ──
                      _buildTrendCard(),
                      AppSpacing.instance.verticalMD,

                      // ── Global Footer Banner ──
                      _buildGlobalBanner(stats),
                      AppSpacing.instance.verticalSM,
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

  // ─── Header ────────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 12, 16, 12),
      color: kBg(context),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.maybePop(context),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: kCard(context),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(Icons.arrow_back_ios_new_rounded,
                  size: 16, color: kText(context)),
            ),
          ),
          SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Clinic Overview',
                  style: TextStyle(
                      fontSize: 12,
                      color: kTextLight(context),
                      letterSpacing: 0.4)),
              Text('Intelligence Center',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: kText(context),
                      letterSpacing: -0.3)),
            ],
          ),
          Spacer(),
          // Live indicator
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: kGreen.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                _LiveDot(),
                SizedBox(width: 5),
                Text('Live',
                    style: TextStyle(
                        fontSize: 12,
                        color: kGreen,
                        fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          AppSpacing.instance.horizontalSM,
          // Export button (NEW)
          GestureDetector(
            onTap: _showExportSheet,
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: kCard(context),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(Icons.ios_share_rounded,
                  size: 17, color: kPrimary),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Stats Grid ────────────────────────────────────────────
  Widget _buildStatsGrid(ClinicStats stats, bool isLoading) {
    final cards = [
      _StatCardData(
        icon: Icons.people_alt_outlined,
        value: _formatNumber(stats.activeUsers),
        label: 'Active Users',
        delta: stats.activeUsersDelta,
        color: kPrimary,
      ),
      _StatCardData(
        icon: Icons.monitor_heart_outlined,
        value: stats.scansToday.toString(),
        label: 'Scans Today',
        delta: stats.scansTodayDelta,
        color: kAccent,
      ),
      _StatCardData(
        icon: Icons.track_changes_rounded,
        value: '${stats.aiAccuracy}%',
        label: 'AI Accuracy',
        delta: stats.aiAccuracyDelta,
        color: kPrimary,
      ),
      _StatCardData(
        icon: Icons.flag_outlined,
        value: stats.flaggedCases.toString(),
        label: 'Flagged Cases',
        delta: stats.flaggedCasesDelta,
        color: kRed,
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.45,
      ),
      itemCount: 4,
      itemBuilder: (context, i) {
        return isLoading
            ? _ShimmerCard()
            : _AnimatedStatCard(
                data: cards[i],
                delay: Duration(milliseconds: i * 80),
              );
      },
    );
  }

  // ─── Activity Chart ────────────────────────────────────────
  Widget _buildActivityCard() {
    return StreamBuilder<DocumentSnapshot>(
      stream: _activityStream,
      builder: (context, snap) {
        List<FlSpot> spots = _demoActivitySpots();
        double growth = 24;

        if (snap.hasData && snap.data!.exists) {
          final d = snap.data!.data() as Map<String, dynamic>;
          growth = (d['weeklyGrowth'] ?? 24).toDouble();
          final raw = d['data'] as List<dynamic>?;
          if (raw != null && raw.isNotEmpty) {
            spots = raw.asMap().entries.map((e) {
              return FlSpot(e.key.toDouble(),
                  (e.value['count'] as num).toDouble());
            }).toList();
          }
        }

        return _SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Scan Activity',
                            style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: kText(context))),
                        Text('Last 7 days',
                            style:
                                TextStyle(fontSize: 12, color: kTextLight(context))),
                      ],
                    ),
                  ),
                  // Time range pills (NEW)
                  Row(
                    children: _ranges.map((r) {
                      final sel = r == _selectedRange;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedRange = r),
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 200),
                          margin: EdgeInsets.only(left: 4),
                          padding: EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: sel ? kPrimary : Colors.transparent,
                            borderRadius: AppRadius.smRadius,
                          ),
                          child: Text(r,
                              style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: sel ? AppColors.surface : kTextLight(context))),
                        ),
                      );
                    }).toList(),
                  ),
                  AppSpacing.instance.horizontalSM,
                  Text('+${growth.toInt()}%',
                      style: TextStyle(
                          color: kGreen,
                          fontSize: 14,
                          fontWeight: FontWeight.w700)),
                ],
              ),
              AppSpacing.instance.verticalMD,
              SizedBox(
                height: 110,
                child: LineChart(
                  LineChartData(
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: 50,
                      getDrawingHorizontalLine: (_) => FlLine(
                        color: kBg(context),
                        strokeWidth: 1,
                      ),
                    ),
                    titlesData: FlTitlesData(
                      leftTitles:
                          AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      rightTitles:
                          AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      topTitles:
                          AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            final days = ['Tue','Wed','Thu','Fri','Sat','Sun','Mon'];
                            final i = value.toInt();
                            if (i < 0 || i >= days.length) return SizedBox();
                            return Padding(
                              padding: EdgeInsets.only(top: 6),
                              child: Text(days[i],
                                  style: TextStyle(
                                      fontSize: 10, color: kTextLight(context))),
                            );
                          },
                          reservedSize: 24,
                        ),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    lineBarsData: [
                      LineChartBarData(
                        spots: spots,
                        isCurved: true,
                        curveSmoothness: 0.35,
                        color: kPrimary,
                        barWidth: 2.5,
                        isStrokeCapRound: true,
                        dotData: FlDotData(
                          show: true,
                          getDotPainter: (spot, _, _, _) =>
                              FlDotCirclePainter(
                            radius: 3.5,
                            color: kPrimary,
                            strokeWidth: 2,
                            strokeColor: AppColors.surface,
                          ),
                        ),
                        belowBarData: BarAreaData(
                          show: true,
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              kPrimary.withValues(alpha: 0.18),
                              kPrimary.withValues(alpha: 0.0),
                            ],
                          ),
                        ),
                      ),
                    ],
                    lineTouchData: LineTouchData(
                      touchTooltipData: LineTouchTooltipData(
                        getTooltipColor: (_) => kPrimary,
                        getTooltipItems: (spots) => spots
                            .map((s) => LineTooltipItem(
                                  '${s.y.toInt()} scans',
                                  TextStyle(
                                      color: AppColors.surface,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600),
                                ))
                            .toList(),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ─── Conditions Card ───────────────────────────────────────
  Widget _buildConditionsCard() {
    return StreamBuilder<DocumentSnapshot>(
      stream: _conditionsStream,
      builder: (context, snap) {
        int normal = 62, mild = 24, severe = 14;
        if (snap.hasData && snap.data!.exists) {
          final d = snap.data!.data() as Map<String, dynamic>;
          normal = (d['normal'] ?? 62).toInt();
          mild = (d['mild'] ?? 24).toInt();
          severe = (d['severe'] ?? 14).toInt();
        }
        return _SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Conditions',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: kText(context))),
              SizedBox(height: 12),
              SizedBox(
                height: 100,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 2,
                    centerSpaceRadius: 28,
                    sections: [
                      PieChartSectionData(
                          value: normal.toDouble(),
                          color: kPrimary,
                          radius: 22,
                          showTitle: false),
                      PieChartSectionData(
                          value: mild.toDouble(),
                          color: kAccent,
                          radius: 20,
                          showTitle: false),
                      PieChartSectionData(
                          value: severe.toDouble(),
                          color: kRed,
                          radius: 18,
                          showTitle: false),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              _LegendRow(color: kPrimary, label: 'Normal', value: '$normal%'),
              AppSpacing.instance.verticalXS,
              _LegendRow(color: kAccent, label: 'Mild', value: '$mild%'),
              AppSpacing.instance.verticalXS,
              _LegendRow(color: kRed, label: 'Severe', value: '$severe%'),
            ],
          ),
        );
      },
    );
  }

  // ─── Regions Card ─────────────────────────────────────────
  Widget _buildRegionsCard() {
    return StreamBuilder<DocumentSnapshot>(
      stream: _regionsStream,
      builder: (context, snap) {
        Map<String, int> data = {'NA': 340, 'EU': 280, 'ASIA': 410, 'LATAM': 190};
        if (snap.hasData && snap.data!.exists) {
          final d = snap.data!.data() as Map<String, dynamic>;
          data = d.map((k, v) => MapEntry(k, (v as num).toInt()));
        }
        final maxVal = data.values.reduce(math.max).toDouble();

        return _SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('By Region',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: kText(context))),
              SizedBox(height: 12),
              SizedBox(
                height: 100,
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceAround,
                    maxY: maxVal * 1.3,
                    gridData: FlGridData(show: false),
                    borderData: FlBorderData(show: false),
                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      topTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      rightTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (v, m) {
                            final keys = data.keys.toList();
                            final i = v.toInt();
                            if (i >= keys.length) return SizedBox();
                            return Text(keys[i],
                                style: TextStyle(
                                    fontSize: 9, color: kTextLight(context)));
                          },
                          reservedSize: 18,
                        ),
                      ),
                    ),
                    barGroups: data.entries.toList().asMap().entries.map((e) {
                      return BarChartGroupData(
                        x: e.key,
                        barRods: [
                          BarChartRodData(
                            toY: e.value.value.toDouble(),
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [kPrimary, kAccent],
                            ),
                            width: 18,
                            borderRadius: BorderRadius.vertical(
                                top: Radius.circular(6)),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ─── NEW: Live Feed Card ──────────────────────────────────
  Widget _buildLiveFeedCard() {
    return StreamBuilder<QuerySnapshot>(
      stream: _db
          .collection('live_scans')
          .orderBy('timestamp', descending: true)
          .limit(4)
          .snapshots(),
      builder: (context, snap) {
        final items = snap.hasData
            ? snap.data!.docs
            : <QueryDocumentSnapshot>[];

        return _SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text('Live Scan Feed',
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: kText(context))),
                  Spacer(),
                  _LiveDot(),
                  SizedBox(width: 5),
                  Text('Real-time',
                      style: TextStyle(
                          fontSize: 11,
                          color: kGreen,
                          fontWeight: FontWeight.w500)),
                ],
              ),
              SizedBox(height: 12),
              if (items.isEmpty)
                ..._demoLiveFeedItems()
              else
                ...items.map((doc) {
                  final d = doc.data() as Map<String, dynamic>;
                  return _LiveFeedRow(
                    patientId: d['patientId'] ?? 'P-???',
                    scanType: d['scanType'] ?? 'Lumbar',
                    status: d['status'] ?? 'Processing',
                    time: (d['timestamp'] as Timestamp?)
                            ?.toDate()
                            .toString()
                            .substring(11, 16) ??
                        '--:--',
                  );
                }),
            ],
          ),
        );
      },
    );
  }

  // ─── AI Insights ──────────────────────────────────────────
  Widget _buildInsightsSection() {
    return StreamBuilder<QuerySnapshot>(
      stream: _insightsStream,
      builder: (context, snap) {
        List<AiInsight> insights = _demoInsights();
        if (snap.hasData && snap.data!.docs.isNotEmpty) {
          insights = snap.data!.docs
              .map((d) => AiInsight.fromFirestore(
                  d.id, d.data() as Map<String, dynamic>))
              .toList();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                        colors: [kGradientStart, kGradientEnd]),
                    borderRadius: AppRadius.xsRadius,
                  ),
                  child: Icon(Icons.psychology_rounded,
                      size: 16, color: AppColors.surface),
                ),
                AppSpacing.instance.horizontalSM,
                Text('AI Insights',
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: kText(context))),
                Spacer(),
                GestureDetector(
                  onTap: () {},
                  child: Text('See All',
                      style: TextStyle(
                          fontSize: 12,
                          color: kPrimary,
                          fontWeight: FontWeight.w600)),
                ),
              ],
            ),
            SizedBox(height: 10),
            ...insights.map((i) => _InsightCard(insight: i)),
          ],
        );
      },
    );
  }

  // ─── NEW: Trend Card ──────────────────────────────────────
  Widget _buildTrendCard() {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Weekly Condition Trend',
              style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: kText(context))),
          AppSpacing.instance.verticalXS,
          Text('Comparison vs last week',
              style: TextStyle(fontSize: 12, color: kTextLight(context))),
          AppSpacing.instance.verticalMD,
          _TrendRow(label: 'Lumbar', value: 0.72, delta: '+8%', color: kRed),
          SizedBox(height: 10),
          _TrendRow(label: 'Cervical', value: 0.45, delta: '+3%', color: kPrimary),
          SizedBox(height: 10),
          _TrendRow(label: 'Thoracic', value: 0.31, delta: '-2%', color: kGreen),
          SizedBox(height: 10),
          _TrendRow(label: 'Scoliosis', value: 0.18, delta: '+1%', color: kAccent),
        ],
      ),
    );
  }

  // ─── Global Banner ─────────────────────────────────────────
  Widget _buildGlobalBanner(ClinicStats stats) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [kGradientStart, kGradientEnd],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: kPrimary.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.language_rounded,
                color: AppColors.surface, size: 22),
          ),
          SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Global Coverage',
                  style: TextStyle(
                      color: AppColors.pureWhite70,
                      fontSize: 11,
                      fontWeight: FontWeight.w500)),
              Text(
                '${stats.globalCountries} Countries · ${_formatNumber(stats.totalScans)} Scans',
                style: TextStyle(
                    color: AppColors.surface,
                    fontSize: 16,
                    fontWeight: FontWeight.w700),
              ),
            ],
          ),
          Spacer(),
          Icon(Icons.arrow_forward_ios_rounded,
              color: AppColors.pureWhite54, size: 14),
        ],
      ),
    );
  }

  // ─── Helpers ───────────────────────────────────────────────
  String _formatNumber(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return n.toString();
  }

  List<FlSpot> _demoActivitySpots() => [
        FlSpot(0, 120),
        FlSpot(1, 145),
        FlSpot(2, 138),
        FlSpot(3, 162),
        FlSpot(4, 155),
        FlSpot(5, 189),
        FlSpot(6, 201),
      ];

  List<AiInsight> _demoInsights() => [
        AiInsight(
          id: '1',
          title: 'Lumbar issues rising',
          description: '18% increase in lumbar flags this week',
          severity: 'high',
          timestamp: DateTime.now(),
        ),
        AiInsight(
          id: '2',
          title: 'Posture model updated',
          description: 'New v3.2 improves detection by 4%',
          severity: 'info',
          timestamp: DateTime.now().subtract(Duration(hours: 2)),
        ),
        AiInsight(
          id: '3',
          title: 'Peak scan hours',
          description: 'Most activity between 7–9 PM',
          severity: 'info',
          timestamp: DateTime.now().subtract(Duration(hours: 5)),
        ),
      ];

  List<Widget> _demoLiveFeedItems() => [
        _LiveFeedRow(patientId: 'P-4821', scanType: 'Lumbar X-Ray', status: 'Analyzing', time: '14:32'),
        _LiveFeedRow(patientId: 'P-4820', scanType: 'Cervical MRI', status: 'Complete', time: '14:28'),
        _LiveFeedRow(patientId: 'P-4819', scanType: 'Thoracic Scan', status: 'Flagged', time: '14:21'),
      ];

  void _showExportSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: EdgeInsets.all(AppSpacing.lgValue),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40, height: 4,
              margin: EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Text('Export Report',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: kText(context))),
            SizedBox(height: 20),
            _ExportOption(icon: Icons.picture_as_pdf_rounded, label: 'Export as PDF', color: kRed),
            SizedBox(height: 12),
            _ExportOption(icon: Icons.table_chart_rounded, label: 'Export as CSV', color: kGreen),
            SizedBox(height: 12),
            _ExportOption(icon: Icons.share_rounded, label: 'Share Summary', color: kPrimary),
            AppSpacing.instance.verticalSM,
          ],
        ),
      ),
    );
  }
}

// ─── Sub-Widgets ───────────────────────────────────────────────

class _StatCardData {
  final IconData icon;
  final String value;
  final String label;
  final double delta;
  final Color color;

  _StatCardData({
    required this.icon,
    required this.value,
    required this.label,
    required this.delta,
    required this.color,
  });
}

class _AnimatedStatCard extends StatefulWidget {
  final _StatCardData data;
  final Duration delay;

  _AnimatedStatCard({required this.data, required this.delay});

  @override
  State<_AnimatedStatCard> createState() => _AnimatedStatCardState();
}

class _AnimatedStatCardState extends State<_AnimatedStatCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: Duration(milliseconds: 600));
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    Future.delayed(widget.delay, () {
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
    return FadeTransition(
      opacity: _anim,
      child: SlideTransition(
        position: Tween<Offset>(
                begin: Offset(0, 0.2), end: Offset.zero)
            .animate(_anim),
        child: _StatCardContent(data: widget.data),
      ),
    );
  }
}

class _StatCardContent extends StatelessWidget {
  final _StatCardData data;

  _StatCardContent({required this.data});

  @override
  Widget build(BuildContext context) {
    final isNeg = data.delta < 0;
    final deltaColor = (data.label == 'Flagged Cases')
        ? (isNeg ? kGreen : kRed)
        : (isNeg ? kRed : kGreen);

    return Container(
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kCard(context),
        borderRadius: AppRadius.mdRadius,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: data.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(data.icon, size: 17, color: data.color),
          ),
          Spacer(),
          Text(data.value,
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: kText(context),
                  letterSpacing: -0.5)),
          SizedBox(height: 2),
          Row(
            children: [
              Expanded(
                child: Text(data.label,
                    style: TextStyle(
                        fontSize: 11,
                        color: kTextLight(context),
                        fontWeight: FontWeight.w400)),
              ),
              Row(
                children: [
                  Icon(
                    isNeg
                        ? Icons.trending_down_rounded
                        : Icons.trending_up_rounded,
                    size: 13,
                    color: deltaColor,
                  ),
                  SizedBox(width: 2),
                  Text(
                    '${isNeg ? '' : '+'}${data.delta}%',
                    style: TextStyle(
                        fontSize: 11,
                        color: deltaColor,
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final Widget child;

  _SectionCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.mdValue),
      decoration: BoxDecoration(
        color: kCard(context),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 14,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _LegendRow extends StatelessWidget {
  final Color color;
  final String label;
  final String value;

  _LegendRow(
      {required this.color, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        SizedBox(width: 6),
        Expanded(
          child: Text(label,
              style: TextStyle(fontSize: 11, color: kTextLight(context))),
        ),
        Text(value,
            style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: kText(context))),
      ],
    );
  }
}

class _LiveDot extends StatefulWidget {
  @override
  State<_LiveDot> createState() => _LiveDotState();
}

class _LiveDotState extends State<_LiveDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _c;
  late Animation<double> _a;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
        vsync: this, duration: Duration(milliseconds: 900))
      ..repeat(reverse: true);
    _a = Tween<double>(begin: 0.4, end: 1.0).animate(_c);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _a,
      child: Container(
        width: 7,
        height: 7,
        decoration:
            BoxDecoration(color: kGreen, shape: BoxShape.circle),
      ),
    );
  }
}

class _LiveFeedRow extends StatelessWidget {
  final String patientId;
  final String scanType;
  final String status;
  final String time;

  _LiveFeedRow({
    required this.patientId,
    required this.scanType,
    required this.status,
    required this.time,
  });

  Color get statusColor {
    switch (status) {
      case 'Flagged':
        return kRed;
      case 'Complete':
        return kGreen;
      default:
        return kPrimary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: kBg(context),
        borderRadius: AppRadius.smRadius,
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: kPrimary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.document_scanner_outlined,
                size: 16, color: kPrimary),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(patientId,
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: kText(context))),
                Text(scanType,
                    style: TextStyle(
                        fontSize: 11, color: kTextLight(context))),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding:
                    EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: AppRadius.xsRadius,
                ),
                child: Text(status,
                    style: TextStyle(
                        fontSize: 10,
                        color: statusColor,
                        fontWeight: FontWeight.w600)),
              ),
              SizedBox(height: 2),
              Text(time,
                  style: TextStyle(
                      fontSize: 10, color: kTextLight(context))),
            ],
          ),
        ],
      ),
    );
  }
}

class _InsightCard extends StatelessWidget {
  final AiInsight insight;

  _InsightCard({required this.insight});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kCard(context),
        borderRadius: AppRadius.mdRadius,
        border: Border(
          left: BorderSide(color: insight.severityColor, width: 3),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: insight.severityColor,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(insight.title,
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: kText(context))),
                SizedBox(height: 2),
                Text(insight.description,
                    style: TextStyle(
                        fontSize: 11, color: kTextLight(context))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TrendRow extends StatefulWidget {
  final String label;
  final double value;
  final String delta;
  final Color color;

  _TrendRow({
    required this.label,
    required this.value,
    required this.delta,
    required this.color,
  });

  @override
  State<_TrendRow> createState() => _TrendRowState();
}

class _TrendRowState extends State<_TrendRow>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: Duration(milliseconds: 900));
    _anim = Tween<double>(begin: 0, end: widget.value).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOut),
    );
    Future.delayed(Duration(milliseconds: 300), () {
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
    return Row(
      children: [
        SizedBox(
          width: 70,
          child: Text(widget.label,
              style: TextStyle(fontSize: 12, color: kText(context))),
        ),
        Expanded(
          child: AnimatedBuilder(
            animation: _anim,
            builder: (_, _) => ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: _anim.value,
                minHeight: 8,
                backgroundColor: kBg(context),
                valueColor: AlwaysStoppedAnimation(widget.color),
              ),
            ),
          ),
        ),
        SizedBox(width: 10),
        Text(widget.delta,
            style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: widget.delta.startsWith('-') ? kRed : kGreen)),
      ],
    );
  }
}

class _ExportOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  _ExportOption(
      {required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.mdValue, vertical: 14),
        decoration: BoxDecoration(
          color: kBg(context),
          borderRadius: AppRadius.smdRadius,
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 20),
            SizedBox(width: 12),
            Text(label,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: kText(context))),
          ],
        ),
      ),
    );
  }
}

class _ShimmerCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Color(0xFFE8EDF2),
      highlightColor: Color(0xFFF5F7FA),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: AppRadius.mdRadius,
        ),
      ),
    );
  }
}

