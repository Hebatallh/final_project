import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../scan/posture_services.dart';
import '../../../scan/presentation/pages/camera_view_screen.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/shared/widgets/pages/base_page.dart';

// ════════════════════════════════════════════════════════════════════════════
// COLORS
// ════════════════════════════════════════════════════════════════════════════
const _kPrimary = Color(0xFF1976D2);
const _kAccent = AppColors.gradTeal;
const _kGreen = Color(0xFF26A69A);
const _kRed = Color(0xFFEF5350);
const _kOrange = Color(0xFFFF7043);
const _kAmber = Color(0xFFFFA000);
const _kGray = AppColors.scanGrey500;
const _kBg = Color(0xFFF0F4F8);
const _kTextPrimary = AppColors.scanCardSurface;
const _kTextSecondary = AppColors.scanGrey500;
const _kCardBg = AppColors.surface;
const _kCardShadow = Color(0x0A000000);

// ════════════════════════════════════════════════════════════════════════════
// MODELS
// ════════════════════════════════════════════════════════════════════════════
enum TimePeriod { oneMonth, threeMonths, sixMonths, oneYear }

extension TimePeriodLabel on TimePeriod {
  String get label {
    switch (this) {
      case TimePeriod.oneMonth:
        return '1 Month';
      case TimePeriod.threeMonths:
        return '3 Months';
      case TimePeriod.sixMonths:
        return '6 Months';
      case TimePeriod.oneYear:
        return '1 Year';
    }
  }
}

class ScanHistoryItem {
  final String title;
  final String date;
  final int score;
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
//   description         → نص طبي
//   detailed_report     → List<String> أسباب سريرية
//   confidence          → double (0-100) ثقة نموذج ML
//   posture_health_score→ double (0-100) صحة القوام الكلية
//   severity_score      → int نقاط الشدة الطبية
//   kyphosis_percentage → double (0-100) نسبة الحدب
//   model_probability   → { "good": double, "poor": double }
//   features            → map الميزات الخام (shoulder_ratio, neck_angle, ...)
class KyphosisAnalysis {
  final String label;
  final String description;
  final List<String> detailedReport;
  final double confidence;
  final double postureHealthScore;
  final int severityScore;
  final double kyphosisPercentage;
  final double modelProbGood;
  final double modelProbPoor;
  final Map<String, dynamic> features;

  // ─── مشتقات محسوبة من بيانات الـ API ─────────────────────
  bool get needsDoctorVisit =>
      label == 'Severe Kyphosis' || label == 'Moderate Kyphosis';

  String get severity {
    switch (label) {
      case 'Straight':
        return 'Normal';
      case 'Mild Kyphosis':
        return 'Mild';
      case 'Moderate Kyphosis':
        return 'Moderate';
      case 'Severe Kyphosis':
        return 'Severe';
      default:
        return 'Unknown';
    }
  }

  String get riskLevel {
    if (severityScore >= 10) return 'High';
    if (severityScore >= 5) return 'Medium';
    return 'Low';
  }

  double get kyphosisAngle {
    final trunk = features['trunk_angle'];
    if (trunk != null && trunk is num && !trunk.isNaN) {
      return (180.0 - trunk.toDouble()).clamp(0.0, 90.0);
    }
    return (kyphosisPercentage * 0.6).clamp(0.0, 90.0);
  }

  double get shoulderSymmetryScore {
    final ratio = features['shoulder_ratio'];
    if (ratio != null && ratio is num && !ratio.isNaN) {
      return ((1.0 - ratio.toDouble().clamp(0.0, 1.0)) * 100).clamp(0.0, 100.0);
    }
    return double.nan;
  }

  double get neckAngle {
    final v = features['neck_angle'];
    if (v != null && v is num && !v.isNaN) return v.toDouble();
    return double.nan;
  }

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
    final rawReport = result['detailed_report'];
    List<String> report = [];
    if (rawReport is List) {
      report = rawReport.map((e) => e.toString()).toList();
    }

    final probMap = result['model_probability'] as Map<String, dynamic>? ?? {};
    final probGood = (probMap['good'] as num?)?.toDouble() ?? 0.0;
    final probPoor = (probMap['poor'] as num?)?.toDouble() ?? 0.0;
    final featuresRaw = result['features'] as Map<String, dynamic>? ?? {};

    return KyphosisAnalysis(
      label: result['label'] as String? ?? 'Unknown',
      description: result['description'] as String? ?? '',
      detailedReport: report,
      confidence: (result['confidence'] as num?)?.toDouble() ?? 0.0,
      postureHealthScore:
          (result['posture_health_score'] as num?)?.toDouble() ?? 0.0,
      severityScore: (result['severity_score'] as num?)?.toInt() ?? 0,
      kyphosisPercentage:
          (result['kyphosis_percentage'] as num?)?.toDouble() ?? 0.0,
      modelProbGood: probGood,
      modelProbPoor: probPoor,
      features: featuresRaw,
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════
// SCREEN
// ════════════════════════════════════════════════════════════════════════════
class ProgressTrackingScreen extends BasePageStateful {
  const ProgressTrackingScreen({super.key});

  @override
  bool get useBackgroundGradient => false;
  @override
  bool get useSafeArea => false;
  @override
  bool get usePageAnimation => false;

  @override
  State<ProgressTrackingScreen> createState() => _ProgressTrackingScreenState();
}

class _ProgressTrackingScreenState extends BasePageState<ProgressTrackingScreen>
    with SingleTickerProviderStateMixin {
  TimePeriod _selectedPeriod = TimePeriod.sixMonths;

  late AnimationController _fadeCtrl;
  late Animation<double> _fadeAnim;

  bool _isAnalyzing = false;
  KyphosisAnalysis? _result;
  String? _analysisError;

  final List<ScanHistoryItem> _scanHistory = const [
    ScanHistoryItem(
      title: 'Full Posture Scan',
      date: 'Today',
      score: 85,
      trend: 'improved',
    ),
    ScanHistoryItem(
      title: 'Full Posture Scan',
      date: '2 weeks',
      score: 80,
      trend: 'stable',
    ),
    ScanHistoryItem(
      title: 'Side View Scan',
      date: '1 month',
      score: 75,
      trend: 'improved',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeIn);
    _fadeCtrl.forward();

    if (PendingAnalysis.hasPending) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _runPendingAnalysis(),
      );
    }
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    super.dispose();
  }

  // ─── تشغيل التحليل من الـ API ────────────────────────────
  Future<void> _runPendingAnalysis() async {
    final images = PendingAnalysis.pendingImages;
    if (images == null || images.length < 3) return;

    setState(() {
      _isAnalyzing = true;
      _analysisError = null;
      _result = null;
    });

    try {
      final postureService = PostureService();
      final raw = await postureService.sendImages(
        images[0],
        images[1],
        images[2],
      );

      if (!mounted) return;

      if (raw == null) {
        setState(() {
          _isAnalyzing = false;
          _analysisError = 'No response from server. Please try again.';
        });
        return;
      }

      if (raw['label'] == 'Retake Image') {
        setState(() {
          _isAnalyzing = false;
          _analysisError =
              'Could not detect pose clearly. Please retake photos in better lighting.';
        });
        PendingAnalysis.clear();
        return;
      }

      final analysis = KyphosisAnalysis.fromApiResult(raw);
      setState(() {
        _isAnalyzing = false;
        _result = analysis;
      });
      PendingAnalysis.clear();
      _showAnalysisCompleteDialog(analysis);
    } catch (e) {
      debugPrint('Analysis error: $e');
      if (mounted) {
        setState(() {
          _isAnalyzing = false;
          _analysisError = 'Failed to analyze: ${e.toString()}';
        });
      }
    }
  }

  // ─── Dialog اكتمال التحليل ───────────────────────────────
  void _showAnalysisCompleteDialog(KyphosisAnalysis r) {
    final Color col = _severityColor(r.severity);

    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: AppColors.pureBlack54,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lgValue),
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 480),
          curve: Curves.elasticOut,
          builder: (_, v, child) => Transform.scale(scale: v, child: child),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: col.withOpacity(0.25),
                  blurRadius: 40,
                  offset: const Offset(0, 16),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ─── Header ──────────────────────
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 28),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [col.withOpacity(0.15), col.withOpacity(0.04)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(28),
                    ),
                  ),
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: col.withOpacity(0.12),
                            ),
                          ),
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: col.withOpacity(0.20),
                            ),
                          ),
                          Icon(Icons.analytics_rounded, size: 34, color: col),
                        ],
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'Analysis Complete!',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: _kTextPrimary,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Your posture results are ready',
                        style: TextStyle(fontSize: 13, color: AppColors.scanGrey500),
                      ),
                    ],
                  ),
                ),

                // ─── Stats ───────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: _dialogStat(
                              label: 'Kyphosis',
                              value:
                                  '${r.kyphosisPercentage.toStringAsFixed(1)}%',
                              icon: Icons.rotate_right_rounded,
                              color: col,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _dialogStat(
                              label: 'Health Score',
                              value:
                                  '${r.postureHealthScore.toStringAsFixed(1)}/100',
                              icon: Icons.monitor_heart_rounded,
                              color: _kPrimary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _dialogStat(
                              label: 'AI Confidence',
                              value: '${r.confidence.toStringAsFixed(1)}%',
                              icon: Icons.verified_rounded,
                              color: _kGreen,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _dialogStat(
                              label: 'Severity',
                              value: r.severity,
                              icon: Icons.warning_amber_rounded,
                              color: col,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: r.needsDoctorVisit
                              ? const Color(0xFFFFEBEE)
                              : const Color(0xFFE8F5E9),
                          borderRadius: AppRadius.smdRadius,
                          border: Border.all(
                            color: r.needsDoctorVisit
                                ? AppColors.scanRed200
                                : AppColors.scanGreen200,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              r.needsDoctorVisit
                                  ? Icons.local_hospital_rounded
                                  : Icons.fitness_center_rounded,
                              color: r.needsDoctorVisit
                                  ? AppColors.scanRed600
                                  : AppColors.scanGreen600,
                              size: 22,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                r.needsDoctorVisit
                                    ? 'A specialist visit is recommended'
                                    : 'Corrective exercises are sufficient',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: r.needsDoctorVisit
                                      ? AppColors.scanRed700
                                      : AppColors.scanSuccessIcon,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // ─── Button ──────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(ctx),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: col,
                        foregroundColor: AppColors.surface,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: AppRadius.smdRadius,
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'View Full Report',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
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

  Widget _dialogStat({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: AppRadius.smdRadius,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 13, color: color),
              const SizedBox(width: 5),
              Text(
                label,
                style: TextStyle(fontSize: 10, color: AppColors.scanHintGrey),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  // ════════════════════════════════════════════════════════
  // القسم الديناميكي الكامل (كل القيم من الـ API)
  // ════════════════════════════════════════════════════════
  Widget _buildDynamicResultSection() {
    final r = _result!;
    final col = _severityColor(r.severity);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ══ بطاقة الملخص الرئيسي ═══════════════════════
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [col.withOpacity(0.12), AppColors.surface],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: col.withOpacity(0.3)),
            boxShadow: [
              BoxShadow(
                color: col.withOpacity(0.12),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Diagnosis',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.scanGrey500,
                          ),
                        ),
                        AppSpacing.instance.verticalXS,
                        Text(
                          r.label,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: col,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          r.description,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.scanHintGrey,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: col.withOpacity(0.1),
                      border: Border.all(color: col, width: 2.5),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(_riskIcon(r.riskLevel), color: col, size: 20),
                        Text(
                          r.riskLevel,
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: col,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Text(
                    'Health Score:',
                    style: TextStyle(fontSize: 12, color: AppColors.scanHintGrey),
                  ),
                  AppSpacing.instance.horizontalSM,
                  Text(
                    '${r.postureHealthScore.toStringAsFixed(1)}/100',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: col,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: r.postureHealthScore / 100,
                  backgroundColor: AppColors.scanGrey200,
                  valueColor: AlwaysStoppedAnimation<Color>(col),
                  minHeight: 7,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // ══ شبكة البطاقات الديناميكية ══════════════════
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.4,
          children: [
            // 1️⃣ نسبة الحدب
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

            // 2️⃣ زاوية الحدب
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

            // 3️⃣ شدة الحدب
            _dynCard(
              title: 'Clinical Severity',
              value: '${r.severityScore}/16',
              subtitle: r.severity,
              icon: Icons.medical_information_rounded,
              color: col,
              progress: (r.severityScore / 16).clamp(0.0, 1.0),
            ),

            // 4️⃣ ثقة الذكاء الاصطناعي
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

            // 5️⃣ تماثل الكتفين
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

            // 6️⃣ زاوية الرقبة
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

            // 7️⃣ تماثل الحوض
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

            // 8️⃣ احتمال الوضعية السيئة
            _dynCard(
              title: 'Poor Posture Risk',
              value: '${(r.modelProbPoor * 100).toStringAsFixed(1)}%',
              subtitle: r.modelProbPoor <= 0.3
                  ? 'Low risk'
                  : r.modelProbPoor <= 0.6
                  ? 'Moderate risk'
                  : 'High risk',
              icon: Icons.warning_amber_rounded,
              color: r.modelProbPoor <= 0.3
                  ? _kGreen
                  : r.modelProbPoor <= 0.6
                  ? _kOrange
                  : _kRed,
              progress: r.modelProbPoor,
            ),
          ],
        ),
        const SizedBox(height: 12),

        _buildDoctorCard(r),
        const SizedBox(height: 12),

        if (r.detailedReport.isNotEmpty) _buildDetailedReportCard(r),
        AppSpacing.instance.verticalMD,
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
        borderRadius: AppRadius.mdRadius,
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
          const BoxShadow(
            color: _kCardShadow,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: AppRadius.xsRadius,
            ),
            child: Icon(icon, size: 15, color: color),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 10,
                  color: _kTextSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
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
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 9,
                  color: color.withOpacity(0.85),
                  fontWeight: FontWeight.w500,
                ),
              ),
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
          colors: isDr
              ? [const Color(0xFFFFEBEE), AppColors.surface]
              : [const Color(0xFFE8F5E9), AppColors.surface],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: isDr ? AppColors.scanRed200 : AppColors.scanGreen200),
        boxShadow: [
          BoxShadow(
            color: (isDr ? _kRed : _kGreen).withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDr ? Colors.red[100] : Colors.green[100],
            ),
            child: Icon(
              isDr
                  ? Icons.local_hospital_rounded
                  : Icons.fitness_center_rounded,
              color: isDr ? AppColors.scanRed600 : AppColors.scanGreen600,
              size: 28,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isDr
                      ? 'Doctor Visit Recommended'
                      : 'Exercise Program Sufficient',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: isDr ? AppColors.scanRed800 : AppColors.scanGreen800,
                  ),
                ),
                AppSpacing.instance.verticalXS,
                Text(
                  isDr
                      ? 'Kyphosis ${r.kyphosisPercentage.toStringAsFixed(1)}% with severity score ${r.severityScore}/16 requires medical evaluation.'
                      : 'Kyphosis ${r.kyphosisPercentage.toStringAsFixed(1)}% can be managed with daily corrective exercises.',
                  style: TextStyle(
                    fontSize: 12,
                    color: isDr ? AppColors.scanRed700 : AppColors.scanSuccessIcon,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailedReportCard(KyphosisAnalysis r) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _kCardBg,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(color: _kCardShadow, blurRadius: 8, offset: Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.smValue),
                decoration: BoxDecoration(
                  color: _kPrimary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.assignment_rounded,
                  color: _kPrimary,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'Clinical Report',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: _kTextPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...r.detailedReport.asMap().entries.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: _kPrimary.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '${e.key + 1}',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: _kPrimary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      e.value,
                      style: const TextStyle(
                        fontSize: 13,
                        color: _kTextPrimary,
                        height: 1.5,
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
  }

  // ════════════════════════════════════════════════════════
  // BUILD
  // ════════════════════════════════════════════════════════
  @override
  Widget buildBody(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return FadeTransition(
        opacity: _fadeAnim,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            _buildAppBar(),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  AppSpacing.instance.verticalMD,

                  if (_isAnalyzing) _buildAnalyzingCard(),
                  if (_analysisError != null) _buildErrorCard(),

                  if (_result != null)
                    _buildDynamicResultSection()
                  else ...[
                    AppSpacing.instance.verticalSM,
                    _buildScoreCard(),
                    AppSpacing.instance.verticalMD,
                    _buildTimePeriodSelector(),
                    AppSpacing.instance.verticalMD,
                    _buildProgressChart(),
                    AppSpacing.instance.verticalMD,
                  ],

                  _buildScanHistory(),
                  AppSpacing.instance.verticalMD,
                  _buildExerciseRecommendations(),
                  const SizedBox(height: 80),
                ]),
              ),
            ),
          ],
        ),
      );
  }

  // ─── AppBar ──────────────────────────────────────────────
  SliverAppBar _buildAppBar() {
    return SliverAppBar(
      backgroundColor: _kBg,
      elevation: 0,
      pinned: true,
      expandedHeight: 60,
      // ✅ إضافة زر رجوع مخصص مع مسافة
      leading: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        // ✅ زيادة المسافة من 16 إلى 48 لتحريك العنوان
        titlePadding: const EdgeInsets.fromLTRB(48, 0, 16, 14),
        title: Row(
          children: [
            const Text(
              'Progress',
              style: TextStyle(
                color: _kTextPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            const Spacer(),
            if (_result != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: _severityColor(_result!.severity),
                  borderRadius: AppRadius.xsRadius,
                ),
                child: Text(
                  '${_result!.severity} ✓',
                  style: const TextStyle(
                    color: AppColors.surface,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ─── Analyzing Card ──────────────────────────────────────
  Widget _buildAnalyzingCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.mdValue),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.mdRadius,
        border: Border.all(color: AppColors.scanBlueBorder),
        boxShadow: [
          BoxShadow(
            color: Color(0x142196F3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 36,
            height: 36,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.scanButtonBlue),
            ),
          ),
          AppSpacing.instance.horizontalMD,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Analyzing Your Posture...',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: Color(0xFF1565C0),
                  ),
                ),
                AppSpacing.instance.verticalXS,
                Text(
                  'AI is processing your photos. This may take a moment.',
                  style: TextStyle(fontSize: 12, color: AppColors.scanHintGrey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── Error Card ──────────────────────────────────────────
  Widget _buildErrorCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.mdValue),
      padding: const EdgeInsets.all(AppSpacing.mdValue),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEBEE),
        borderRadius: AppRadius.mdRadius,
        border: Border.all(color: AppColors.scanRed200),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: AppColors.scanRed600),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _analysisError ?? 'Analysis failed.',
              style: TextStyle(color: AppColors.scanRed700, fontSize: 13),
            ),
          ),
          TextButton(
            onPressed: _runPendingAnalysis,
            child: Text('Retry', style: TextStyle(color: AppColors.scanRed700)),
          ),
        ],
      ),
    );
  }

  // ─── Score Card (pre-scan) ───────────────────────────────
  Widget _buildScoreCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_kPrimary, _kAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: _kPrimary.withOpacity(0.35),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Overall Posture Score',
                  style: TextStyle(
                    color: AppColors.pureWhite70,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  '—',
                  style: TextStyle(
                    color: AppColors.surface,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    height: 1,
                  ),
                ),
                const Text(
                  'Scan to see your score',
                  style: TextStyle(color: Color(0x99FFFFFF), fontSize: 12),
                ),
                const SizedBox(height: 12),
                _scoreBadge('Awaiting Scan', Icons.camera_alt_rounded),
              ],
            ),
          ),
          SizedBox(
            width: 90,
            height: 90,
            child: Stack(
              alignment: Alignment.center,
              children: [
                const CircularProgressIndicator(
                  value: 0,
                  strokeWidth: 8,
                  backgroundColor: AppColors.pureWhite24,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.surface),
                ),
                const Text(
                  '?',
                  style: TextStyle(
                    color: AppColors.surface,
                    fontWeight: FontWeight.bold,
                    fontSize: 26,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _scoreBadge(String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(0.25),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.surface),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.surface,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Time Period Selector ────────────────────────────────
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
              margin: const EdgeInsets.only(right: AppSpacing.smValue),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: selected ? _kPrimary : _kCardBg,
                borderRadius: BorderRadius.circular(20),
                boxShadow: selected
                    ? [
                        BoxShadow(
                          color: _kPrimary.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ]
                    : [
                        const BoxShadow(
                          color: _kCardShadow,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
              ),
              child: Text(
                period.label,
                style: TextStyle(
                  color: selected ? AppColors.surface : _kTextSecondary,
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 13,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ─── Progress Chart (pre-scan placeholder) ──────────────
  Widget _buildProgressChart() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: _kCardBg,
        borderRadius: AppRadius.mdRadius,
        boxShadow: const [
          BoxShadow(color: _kCardShadow, blurRadius: 8, offset: Offset(0, 3)),
        ],
      ),
      child: const Center(
        child: Text(
          'Connect camera to see progress chart',
          style: TextStyle(color: _kTextSecondary, fontSize: 13),
        ),
      ),
    );
  }

  // ─── Scan History ────────────────────────────────────────
  Widget _buildScanHistory() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Scan History',
          style: TextStyle(
            color: _kTextPrimary,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        ..._scanHistory.map(_buildScanHistoryItem),
      ],
    );
  }

  Widget _buildScanHistoryItem(ScanHistoryItem item) {
    final trendColor = item.trend == 'improved'
        ? _kGreen
        : item.trend == 'declined'
        ? _kRed
        : _kGray;
    final trendIcon = item.trend == 'improved'
        ? Icons.trending_up
        : item.trend == 'declined'
        ? Icons.trending_down
        : Icons.trending_flat;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _kCardBg,
        borderRadius: AppRadius.smdRadius,
        boxShadow: const [
          BoxShadow(color: _kCardShadow, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: _kPrimary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.document_scanner_rounded,
              color: _kPrimary,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    color: _kTextPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                Text(
                  item.date,
                  style: const TextStyle(color: _kTextSecondary, fontSize: 11),
                ),
              ],
            ),
          ),
          Row(
            children: [
              Text(
                '${item.score}',
                style: const TextStyle(
                  color: _kTextPrimary,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 6),
              Icon(trendIcon, color: trendColor, size: 18),
            ],
          ),
        ],
      ),
    );
  }

  // ─── Exercise Recommendations ────────────────────────────
  Widget _buildExerciseRecommendations() {
    final exercises = _result != null
        ? _dynamicExercises(_result!.severity)
        : _defaultExercises();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recommended Exercises',
          style: TextStyle(
            color: _kTextPrimary,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        ...exercises.map(
          (e) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: _kCardBg,
              borderRadius: AppRadius.smdRadius,
              boxShadow: const [
                BoxShadow(
                  color: _kCardShadow,
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: _kAccent.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(e['icon'] as IconData, color: _kAccent, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        e['title'] as String,
                        style: const TextStyle(
                          color: _kTextPrimary,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                      if (e['desc'] != null)
                        Text(
                          e['desc'] as String,
                          style: const TextStyle(
                            color: _kTextSecondary,
                            fontSize: 11,
                          ),
                        ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _kAccent.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    e['duration'] as String,
                    style: const TextStyle(
                      color: _kAccent,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  List<Map<String, dynamic>> _dynamicExercises(String severity) {
    if (severity == 'Severe' || severity == 'Moderate') {
      return [
        {
          'icon': Icons.self_improvement,
          'title': 'Thoracic Extension Stretch',
          'desc': 'Supervised by physiotherapist',
          'duration': '10 min',
        },
        {
          'icon': Icons.fitness_center,
          'title': 'Deep Core Activation',
          'desc': 'Foundation for spinal support',
          'duration': '15 min',
        },
        {
          'icon': Icons.accessibility_new,
          'title': 'Scapular Retraction',
          'desc': 'Strengthens upper back',
          'duration': '12 min',
        },
        {
          'icon': Icons.air_rounded,
          'title': 'Breathing Exercises',
          'desc': 'Improves chest expansion',
          'duration': '8 min',
        },
      ];
    }
    return [
      {
        'icon': Icons.self_improvement,
        'title': 'Posture Correction',
        'desc': 'Daily standing posture training',
        'duration': '15 min',
      },
      {
        'icon': Icons.fitness_center,
        'title': 'Core Strengthening',
        'desc': 'Plank & back extensions',
        'duration': '20 min',
      },
      {
        'icon': Icons.accessibility_new,
        'title': 'Flexibility Routine',
        'desc': 'Chest & shoulder opening',
        'duration': '10 min',
      },
    ];
  }

  List<Map<String, dynamic>> _defaultExercises() => [
    {
      'icon': Icons.self_improvement,
      'title': 'Posture Correction',
      'desc': null,
      'duration': '15 min',
    },
    {
      'icon': Icons.fitness_center,
      'title': 'Core Strengthening',
      'desc': null,
      'duration': '20 min',
    },
    {
      'icon': Icons.accessibility_new,
      'title': 'Flexibility Routine',
      'desc': null,
      'duration': '10 min',
    },
  ];

  // ─── Helpers ─────────────────────────────────────────────
  Color _severityColor(String severity) {
    switch (severity) {
      case 'Severe':
        return _kRed;
      case 'Moderate':
        return _kOrange;
      case 'Mild':
        return _kAmber;
      default:
        return _kGreen;
    }
  }

  IconData _riskIcon(String risk) {
    switch (risk) {
      case 'High':
        return Icons.warning_rounded;
      case 'Medium':
        return Icons.info_rounded;
      default:
        return Icons.check_circle_rounded;
    }
  }
}
