// lib/features/home/presentation/pages/home_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:finalproject/shared/widgets/pages/base_page.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import '../controller/home_controller.dart';

// ════════════════════════════════════════════════════════════
// COLORS
// ════════════════════════════════════════════════════════════
const kPrimary       = Color(0xFF1976D2);
const kAccent        = AppColors.gradTeal;
const kGradientStart = AppColors.intelGradStart;
const kGradientEnd   = AppColors.gradTeal;
const kBg            = Color(0xFFF0F4F8);
const kTextPrimary   = AppColors.scanCardSurface;
const kTextSecondary = AppColors.scanGrey500;
const kCardBg        = AppColors.surface;
const kCardShadow    = Color(0x0A000000);

// ════════════════════════════════════════════════════════════
// MODEL
// ════════════════════════════════════════════════════════════
class RecentScan {
  final String title;
  final String date;
  final String status; // 'normal' | 'review' | 'flagged'

  const RecentScan({
    required this.title,
    required this.date,
    required this.status,
  });
}

// ════════════════════════════════════════════════════════════
// SCREEN — يرث من BasePageStateful (الفكرة الأولى)
// ════════════════════════════════════════════════════════════
class HomeScreen extends BasePageStateful {
  const HomeScreen({super.key});

  @override
  bool get useBackgroundGradient => false;
  @override
  bool get usePageAnimation => false;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends BasePageState<HomeScreen>
    with SingleTickerProviderStateMixin {

  final int    _spineScore     = 85;
  final double _scoreDelta     = 5.0;
  final bool   _hasNotif       = true;

  final List<RecentScan> _recentScans = const [
    RecentScan(
      title:  'Lumbar Spine X-Ray',
      date:   'June 6, 2026',
      status: 'normal',
    ),
    RecentScan(
      title:  'Cervical MRI Scan',
      date:   'June 6, 2026',
      status: 'review',
    ),
  ];

  late AnimationController _heroAnim;
  late Animation<double>   _heroFade;
  late Animation<Offset>   _heroSlide;

  // ─── Lifecycle ───────────────────────────────────────────
  @override
  void initState() {
    super.initState();
    _heroAnim = AnimationController(
      vsync:    this,
      duration: const Duration(milliseconds: 700),
    );
    _heroFade = CurvedAnimation(
        parent: _heroAnim, curve: Curves.easeOut);
    _heroSlide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end:   Offset.zero,
    ).animate(
        CurvedAnimation(parent: _heroAnim, curve: Curves.easeOut));

    _heroAnim.forward();
  }

  @override
  void dispose() {
    _heroAnim.dispose();
    super.dispose();
  }

  // ─── Helpers ─────────────────────────────────────────────
  String get _greeting {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good morning';
    if (h < 17) return 'Good afternoon';
    return 'Good evening';
  }

  String _getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.isEmpty) return '';
    if (parts.length == 1)
      return parts[0].substring(0, 1).toUpperCase();
    return parts[0].substring(0, 1).toUpperCase() +
        parts.last.substring(0, 1).toUpperCase();
  }

  // ─── buildBody (override من BasePageStateful) ────────────
  @override
  Widget buildBody(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor:          Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    return ChangeNotifierProvider(
      create: (_) => HomeController(),
      child: Scaffold(
        backgroundColor: kBg,
        extendBody: true,
        body: FadeTransition(
          opacity: _heroFade,
          child: SlideTransition(
            position: _heroSlide,
            child:    _buildScrollBody(),
          ),
        ),

      ),
    );
  }

  // ─── Scroll Body ─────────────────────────────────────────
  Widget _buildScrollBody() {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(child: _buildHero()),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 100),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _sectionTitle('Quick Actions'),
              const SizedBox(height: 12),
              _buildQuickActions(),
              AppSpacing.instance.verticalLG,
              _buildRecentAnalysisHeader(),
              const SizedBox(height: 12),
              ..._recentScans.map(_buildScanCard),
              AppSpacing.instance.verticalMD,
              _buildDailyTip(),
            ]),
          ),
        ),
      ],
    );
  }

  // ─── Hero ─────────────────────────────────────────────────
  Widget _buildHero() {
    return Consumer<HomeController>(
      builder: (context, controller, child) {
        final String displayName =
            controller.isLoading ? 'Loading...' : controller.userName;
        final String initials = _getInitials(displayName);

        return Container(
          padding: EdgeInsets.only(
            top:    MediaQuery.of(context).padding.top + 12,
            bottom: 28,
            left:   20,
            right:  20,
          ),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [kGradientStart, kGradientEnd],
              begin:  Alignment.centerLeft,
              end:    Alignment.centerRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting Row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _greeting,
                          style: const TextStyle(
                            color:      AppColors.pureWhite70,
                            fontSize:   13,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          displayName,
                          style: const TextStyle(
                            color:         AppColors.surface,
                            fontSize:      22,
                            fontWeight:    FontWeight.w800,
                            letterSpacing: -0.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      _NotifButton(hasNotif: _hasNotif),
                      const SizedBox(width: 10),
                      _AvatarButton(initials: initials),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Score Card
              _buildScoreCard(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildScoreCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color:        AppColors.pureWhite12,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: AppColors.pureWhite15, width: 0.5),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Spine Health Score',
                  style: TextStyle(
                      color: AppColors.pureWhite70, fontSize: 12),
                ),
                AppSpacing.instance.verticalSM,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      '$_spineScore',
                      style: const TextStyle(
                        color:         AppColors.surface,
                        fontSize:      42,
                        fontWeight:    FontWeight.w800,
                        letterSpacing: -1,
                      ),
                    ),
                    AppSpacing.instance.horizontalXS,
                    const Text(
                      '/100',
                      style: TextStyle(
                          color: AppColors.pureWhite54, fontSize: 15),
                    ),
                  ],
                ),
                AppSpacing.instance.verticalSM,
                Row(
                  children: [
                    const Icon(Icons.trending_up_rounded,
                        color: AppColors.pureWhite70, size: 14),
                    AppSpacing.instance.horizontalXS,
                    Text(
                      '+${_scoreDelta.toStringAsFixed(0)}%  from last month',
                      style: const TextStyle(
                          color: AppColors.pureWhite70, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
          _ScoreRing(score: _spineScore),
        ],
      ),
    );
  }

  // ─── Quick Actions ────────────────────────────────────────
  Widget _buildQuickActions() {
    return Row(
      children: [
        Expanded(
          child: _ActionCard(
            icon:      Icons.crop_free_rounded,
            iconColor: kPrimary,
            iconBg:    const Color(0xFFE3F2FD),
            title:     'New Scan',
            subtitle:  'Upload X-ray or MRI',
            onTap:     () {},
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ActionCard(
            icon:      Icons.lightbulb_outline_rounded,
            iconColor: kAccent,
            iconBg:    const Color(0xFFE0F7FA),
            title:     'Daily Tips',
            subtitle:  'Personalized advice',
            onTap:     () {},
          ),
        ),
      ],
    );
  }

  // ─── Recent Analysis Header ───────────────────────────────
  Widget _buildRecentAnalysisHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _sectionTitle('Recent Analysis'),
        GestureDetector(
          onTap: () {},
          child: const Row(
            children: [
              Text(
                'View All',
                style: TextStyle(
                  color:      kPrimary,
                  fontSize:   13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 2),
              Icon(Icons.chevron_right_rounded,
                  color: kPrimary, size: 18),
            ],
          ),
        ),
      ],
    );
  }

  // ─── Scan Card ────────────────────────────────────────────
  Widget _buildScanCard(RecentScan scan) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: _ScanCard(scan: scan),
    );
  }

  // ─── Daily Tip ────────────────────────────────────────────
  Widget _buildDailyTip() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.mdValue),
      decoration: BoxDecoration(
        color:        const Color(0xFFE3F2FD),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width:  40,
            height: 40,
            decoration: BoxDecoration(
              color:        AppColors.pureWhite70,
              borderRadius: AppRadius.smRadius,
            ),
            child: const Icon(Icons.favorite_border_rounded,
                color: kPrimary, size: 20),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Daily Health Tip',
                  style: TextStyle(
                    color:      kPrimary,
                    fontSize:   13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Take regular breaks to stretch your spine. '
                  'Stand up every 30 minutes when sitting for extended periods.',
                  style: TextStyle(
                    color:    Color(0xFF1565C0),
                    fontSize: 12,
                    height:   1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── Section Title ────────────────────────────────────────
  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize:      16,
        fontWeight:    FontWeight.w700,
        color:         kTextPrimary,
        letterSpacing: -0.2,
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
// SUB-WIDGETS
// ════════════════════════════════════════════════════════════

class _NotifButton extends StatelessWidget {
  final bool hasNotif;
  const _NotifButton({required this.hasNotif});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width:  38,
          height: 38,
          decoration: BoxDecoration(
            color: AppColors.pureWhite15,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.notifications_outlined,
              color: AppColors.surface, size: 20),
        ),
        if (hasNotif)
          Positioned(
            top:   4,
            right: 4,
            child: Container(
              width:  8,
              height: 8,
              decoration: BoxDecoration(
                color:  kAccent,
                shape:  BoxShape.circle,
                border: Border.all(
                    color: kGradientStart, width: 1.5),
              ),
            ),
          ),
      ],
    );
  }
}

class _AvatarButton extends StatelessWidget {
  final String initials;
  const _AvatarButton({required this.initials});

  @override
  Widget build(BuildContext context) {
    return Container(
      width:  38,
      height: 38,
      decoration: const BoxDecoration(
        color: kAccent,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          initials,
          style: const TextStyle(
            color:      AppColors.surface,
            fontSize:   12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _ScoreRing extends StatelessWidget {
  final int score;
  const _ScoreRing({required this.score});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width:  80,
      height: 80,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size:    const Size(80, 80),
            painter: _RingPainter(progress: score / 100),
          ),
          const Icon(Icons.monitor_heart_outlined,
              color: AppColors.surface, size: 24),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  const _RingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r  = cx - 6;

    canvas.drawCircle(
      Offset(cx, cy),
      r,
      Paint()
        ..color       = AppColors.surface.withValues(alpha: 0.2)
        ..style       = PaintingStyle.stroke
        ..strokeWidth = 5,
    );

    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: r),
      -1.5707963, // -90°
      2 * 3.14159265 * progress,
      false,
      Paint()
        ..color       = AppColors.surface
        ..style       = PaintingStyle.stroke
        ..strokeWidth = 5
        ..strokeCap   = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.progress != progress;
}

class _ActionCard extends StatelessWidget {
  final IconData     icon;
  final Color        iconColor;
  final Color        iconBg;
  final String       title;
  final String       subtitle;
  final VoidCallback onTap;

  const _ActionCard({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.mdValue),
        decoration: BoxDecoration(
          color:        kCardBg,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color:      kCardShadow,
              blurRadius: 10,
              offset:     Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width:  48,
              height: 48,
              decoration: BoxDecoration(
                color:        iconBg,
                borderRadius: AppRadius.smdRadius,
              ),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            AppSpacing.instance.verticalXL,
            Text(
              title,
              style: const TextStyle(
                fontSize:   14,
                fontWeight: FontWeight.w700,
                color:      kTextPrimary,
              ),
            ),
            AppSpacing.instance.verticalXS,
            Text(
              subtitle,
              style: const TextStyle(
                  fontSize: 11, color: kTextSecondary),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScanCard extends StatelessWidget {
  final RecentScan scan;
  const _ScanCard({required this.scan});

  Color get _badgeColor {
    switch (scan.status) {
      case 'normal':  return const Color(0xFF2E7D32);
      case 'review':  return const Color(0xFFF57F17);
      case 'flagged': return const Color(0xFFC62828);
      default:        return kTextSecondary;
    }
  }

  Color get _badgeBg {
    switch (scan.status) {
      case 'normal':  return const Color(0xFFE8F5E9);
      case 'review':  return const Color(0xFFFFF8E1);
      case 'flagged': return const Color(0xFFFFEBEE);
      default:        return const Color(0xFFF5F5F5);
    }
  }

  String get _badgeLabel {
    switch (scan.status) {
      case 'normal':  return 'Normal';
      case 'review':  return 'Review';
      case 'flagged': return 'Flagged';
      default:        return scan.status;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color:        kCardBg,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color:      kCardShadow,
            blurRadius: 10,
            offset:     Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon Box
          Container(
            width:  54,
            height: 54,
            decoration: BoxDecoration(
              color:        const Color(0xFFE3F2FD),
              borderRadius: AppRadius.smdRadius,
            ),
            child: const Icon(Icons.monitor_heart_outlined,
                color: kPrimary, size: 26),
          ),
          const SizedBox(width: 14),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  scan.title,
                  style: const TextStyle(
                    fontSize:   14,
                    fontWeight: FontWeight.w700,
                    color:      kTextPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  scan.date,
                  style: const TextStyle(
                      fontSize: 12, color: kTextSecondary),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color:        _badgeBg,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    _badgeLabel,
                    style: TextStyle(
                      fontSize:   11,
                      fontWeight: FontWeight.w600,
                      color:      _badgeColor,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Arrow
          const Icon(Icons.chevron_right_rounded,
              color: kTextSecondary, size: 22),
        ],
      ),
    );
  }
}