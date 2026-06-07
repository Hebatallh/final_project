// lib/features/home/presentation/pages/home_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
<<<<<<< HEAD
import 'package:finalproject/shared/widgets/pages/base_page.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import '../controller/home_controller.dart';

// ─── Colors ───────────────────────────────────────────────
const kPrimary       = Color(0xFF7B61FF);
const kAccent        = Color(0xFFBB86FC);
const kGradientStart = Color(0xFF7B61FF);
const kGradientEnd   = Color(0xFFBB86FC);
=======
import '../../../../shared/widgets/navigation/main_shell.dart';
import '../controller/home_controller.dart';

// ─── Colors ───────────────────────────────────────────────
const kPrimary       = Color(0xFF1976D2);
const kAccent        = Color(0xFF00BCD4);
const kGradientStart = Color(0xFF1565C0);
const kGradientEnd   = Color(0xFF00BCD4);
const kBg            = Color(0xFFF0F4F8);
const kTextPrimary   = Color(0xFF1A1A2E);
const kTextSecondary = Color(0xFF9E9E9E);
const kCardBg        = Colors.white;
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
const kCardShadow    = Color(0x0A000000);

// ─── Model ────────────────────────────────────────────────
class RecentScan {
  final String title;
  final String date;
  final String status;   // 'normal' | 'review' | 'flagged'

  const RecentScan({
    required this.title,
    required this.date,
    required this.status,
  });
}

// ─── Screen ───────────────────────────────────────────────
<<<<<<< HEAD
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
=======
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  int _currentNavIndex = 0;

>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
  // بيانات تجريبية — يمكن نقلها لاحقًا إلى الـ Controller
  final int     _spineScore    = 85;
  final double  _scoreDelta    = 5.0;
  final bool    _hasNotif      = true;

  final List<RecentScan> _recentScans = const [
    RecentScan(
        title:  'Lumbar Spine X-Ray',
        date:   'June 6, 2026',
        status: 'normal'),
    RecentScan(
        title:  'Cervical MRI Scan',
        date:   'June 6, 2026',
        status: 'review'),
  ];

  late AnimationController _heroAnim;
  late Animation<double>   _heroFade;
  late Animation<Offset>   _heroSlide;

  @override
  void initState() {
    super.initState();
    _heroAnim = AnimationController(
      vsync:    this,
      duration: const Duration(milliseconds: 700),
    );
    _heroFade = CurvedAnimation(parent: _heroAnim, curve: Curves.easeOut);
    _heroSlide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end:   Offset.zero,
    ).animate(CurvedAnimation(parent: _heroAnim, curve: Curves.easeOut));

    _heroAnim.forward();
  }

  @override
  void dispose() {
    _heroAnim.dispose();
    super.dispose();
  }

  // ─── helpers ──────────────────────────────────────────
  String get _greeting {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good morning';
    if (h < 17) return 'Good afternoon';
    return 'Good evening';
  }

  String _getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts[0].substring(0, 1).toUpperCase();
    return parts[0].substring(0, 1).toUpperCase() +
           parts.last.substring(0, 1).toUpperCase();
  }

  // ─── Build ────────────────────────────────────────────
  @override
<<<<<<< HEAD
  Widget buildBody(BuildContext context) {
=======
  Widget build(BuildContext context) {
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor:           Colors.transparent,
        statusBarIconBrightness:  Brightness.light,
      ),
    );

<<<<<<< HEAD
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: ChangeNotifierProvider(
        create: (_) => HomeController(),
        child: FadeTransition(
=======
    return ChangeNotifierProvider(
      create: (_) => HomeController(),
      child: Scaffold(
        backgroundColor: kBg,
        extendBody: true,
        body: FadeTransition(
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
          opacity:  _heroFade,
          child:    SlideTransition(
            position: _heroSlide,
            child:    _buildBody(),
          ),
        ),
<<<<<<< HEAD
=======
        bottomNavigationBar: AppBottomNavBar(
          currentIndex: _currentNavIndex,
          onTap: (i) => setState(() => _currentNavIndex = i),
        ),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
      ),
    );
  }

  Widget _buildBody() {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // ─── Hero / Score Banner ─────────────────────
        SliverToBoxAdapter(child: _buildHero()),
        // ─── Content ─────────────────────────────────
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 100),
<<<<<<< HEAD
          sliver:                SliverList(
            delegate: SliverChildListDelegate([
              _sectionTitle('Quick Actions'),
              const SizedBox(height: 12),
              _buildQuickActions(context),
              AppSpacing.instance.verticalLG,
              _buildRecentAnalysisHeader(context),
              const SizedBox(height: 12),
              ..._recentScans.map((s) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _ScanCard(scan: s),
              )),
              AppSpacing.instance.verticalMD,
              _buildDailyTip(context),
=======
          sliver:  SliverList(
            delegate: SliverChildListDelegate([
              _sectionTitle('Quick Actions'),
              const SizedBox(height: 12),
              _buildQuickActions(),
              const SizedBox(height: 24),
              _buildRecentAnalysisHeader(),
              const SizedBox(height: 12),
              ..._recentScans.map(_buildScanCard),
              const SizedBox(height: 16),
              _buildDailyTip(),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
            ]),
          ),
        ),
      ],
    );
  }

  // ─── Hero ─────────────────────────────────────────────
  Widget _buildHero() {
    return Consumer<HomeController>(
      builder: (context, controller, child) {
        final String displayName = controller.isLoading ? 'Loading...' : controller.userName;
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
              // ─── Greeting Row ──────────────────────────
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
                            color:      Colors.white70,
                            fontSize:   13,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          displayName,
                          style: const TextStyle(
                            color:       Colors.white,
                            fontSize:    22,
                            fontWeight:  FontWeight.w800,
                            letterSpacing: -0.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // ─── Notif + Avatar ──────────────────
                  Row(
                    children: [
                      _NotifButton(hasNotif: _hasNotif),
                      const SizedBox(width: 10),
                      _AvatarButton(initials: initials),
                    ],
                  ),
                ],
              ),

<<<<<<< HEAD
              AppSpacing.instance.verticalLogoAndTabGap,
=======
              const SizedBox(height: 20),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8

              // ─── Score Card ────────────────────────────
              _buildScoreCard(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildScoreCard() {
    return Container(
      padding:      const EdgeInsets.all(20),
      decoration: BoxDecoration(
<<<<<<< HEAD
        color:        Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.15), width: 0.5),
=======
        color:        Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.15), width: 0.5),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
      ),
      child: Row(
        children: [
          // ─── Score Info ──────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
<<<<<<< HEAD
                Text(
                  'Spine Health Score',
                  style: AppTextStyles.instance.bodySmall.copyWith(
                    color: Colors.white70,
                  ),
                ),
                AppSpacing.instance.verticalSM,
=======
                const Text(
                  'Spine Health Score',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 8),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      '$_spineScore',
                      style: const TextStyle(
                        color:       Colors.white,
                        fontSize:    42,
                        fontWeight:  FontWeight.w800,
                        letterSpacing: -1,
                      ),
                    ),
<<<<<<< HEAD
                    AppSpacing.instance.horizontalXS,
=======
                    const SizedBox(width: 4),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
                    const Text(
                      '/100',
                      style: TextStyle(color: Colors.white54, fontSize: 15),
                    ),
                  ],
                ),
<<<<<<< HEAD
                AppSpacing.instance.verticalSM,
=======
                const SizedBox(height: 8),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
                Row(
                  children: [
                    const Icon(Icons.trending_up_rounded,
                        color: Colors.white70, size: 14),
<<<<<<< HEAD
                    AppSpacing.instance.horizontalXS,
                    Text(
                      '+${_scoreDelta.toStringAsFixed(0)}%  from last month',
                      style: AppTextStyles.instance.bodySmall.copyWith(
                        color: Colors.white70,
                      ),
=======
                    const SizedBox(width: 4),
                    Text(
                      '+${_scoreDelta.toStringAsFixed(0)}%  from last month',
                      style: const TextStyle(
                          color: Colors.white70, fontSize: 12),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ─── Ring Chart ──────────────────────────
          _ScoreRing(score: _spineScore),
        ],
      ),
    );
  }

  // ─── Quick Actions ────────────────────────────────────
<<<<<<< HEAD
  Widget _buildQuickActions(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
=======
  Widget _buildQuickActions() {
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
    return Row(
      children: [
        Expanded(
          child: _ActionCard(
            icon:      Icons.crop_free_rounded,
<<<<<<< HEAD
=======
            iconColor: kPrimary,
            iconBg:    const Color(0xFFE3F2FD),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
            title:     'New Scan',
            subtitle:  'Upload X-ray or MRI',
            onTap:     () {},
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ActionCard(
            icon:      Icons.lightbulb_outline_rounded,
<<<<<<< HEAD
=======
            iconColor: kAccent,
            iconBg:    const Color(0xFFE0F7FA),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
            title:     'Daily Tips',
            subtitle:  'Personalized advice',
            onTap:     () {},
          ),
        ),
      ],
    );
  }

  // ─── Recent Analysis header ───────────────────────────
<<<<<<< HEAD
  Widget _buildRecentAnalysisHeader(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
=======
  Widget _buildRecentAnalysisHeader() {
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _sectionTitle('Recent Analysis'),
        GestureDetector(
          onTap: () {},
          child: Row(
<<<<<<< HEAD
            children: [
              Text(
                'View All',
                style: TextStyle(
                  color:      cs.primary,
=======
            children: const [
              Text(
                'View All',
                style: TextStyle(
                  color:      kPrimary,
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
                  fontSize:   13,
                  fontWeight: FontWeight.w600,
                ),
              ),
<<<<<<< HEAD
              const SizedBox(width: 2),
              Icon(Icons.chevron_right_rounded, color: cs.primary, size: 18),
=======
              SizedBox(width: 2),
              Icon(Icons.chevron_right_rounded, color: kPrimary, size: 18),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
            ],
          ),
        ),
      ],
    );
  }

<<<<<<< HEAD
  // ─── Daily Tip ────────────────────────────────────────
  Widget _buildDailyTip(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:        cs.primary.withValues(alpha: 0.08),
=======
  Widget _buildScanCard(RecentScan scan) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: _ScanCard(scan: scan),
    );
  }

  // ─── Daily Tip ────────────────────────────────────────
  Widget _buildDailyTip() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:        const Color(0xFFE3F2FD),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width:  40,
            height: 40,
            decoration: BoxDecoration(
<<<<<<< HEAD
              color:        cs.primary.withValues(alpha: 0.15),
              borderRadius: AppRadius.smRadius,
            ),
            child: Icon(Icons.favorite_border_rounded,
                color: cs.primary, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
=======
              color:        Colors.white.withOpacity(0.7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.favorite_border_rounded,
                color: kPrimary, size: 20),
          ),
          const SizedBox(width: 12),
          const Expanded(
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Daily Health Tip',
                  style: TextStyle(
<<<<<<< HEAD
                    color:      cs.primary,
=======
                    color:      kPrimary,
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
                    fontSize:   13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
<<<<<<< HEAD
                const SizedBox(height: 4),
                Text(
                  'Take regular breaks to stretch your spine. Stand up every 30 minutes when sitting for extended periods.',
                  style: TextStyle(
                    color:      cs.onSurfaceVariant,
=======
                SizedBox(height: 4),
                Text(
                  'Take regular breaks to stretch your spine. Stand up every 30 minutes when sitting for extended periods.',
                  style: TextStyle(
                    color:      Color(0xFF1565C0),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
                    fontSize:   12,
                    height:     1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── helpers ──────────────────────────────────────────
  Widget _sectionTitle(String text) {
    return Text(
      text,
<<<<<<< HEAD
      style: TextStyle(
        fontSize:    16,
        fontWeight:  FontWeight.w700,
        color:       Theme.of(context).colorScheme.onSurface,
=======
      style: const TextStyle(
        fontSize:    16,
        fontWeight:  FontWeight.w700,
        color:       kTextPrimary,
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
        letterSpacing: -0.2,
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════
// ─── Sub-Widgets ─────────────────────────────────────────────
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
<<<<<<< HEAD
            color:        Colors.white.withValues(alpha: 0.15),
=======
            color:        Colors.white.withOpacity(0.15),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
            shape:        BoxShape.circle,
          ),
          child: const Icon(Icons.notifications_outlined,
              color: Colors.white, size: 20),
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
                border: Border.all(color: kGradientStart, width: 1.5),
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
<<<<<<< HEAD
          style: AppTextStyles.instance.bodySmall.copyWith(
            color: Colors.white,
=======
          style: const TextStyle(
            color:      Colors.white,
            fontSize:   12,
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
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
      child:  Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size:    const Size(80, 80),
            painter: _RingPainter(progress: score / 100),
          ),
          const Icon(Icons.monitor_heart_outlined,
              color: Colors.white, size: 24),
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

    final trackPaint = Paint()
<<<<<<< HEAD
      ..color       = Colors.white.withValues(alpha: 0.2)
=======
      ..color       = Colors.white.withOpacity(0.2)
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
      ..style       = PaintingStyle.stroke
      ..strokeWidth = 5;

    final progressPaint = Paint()
      ..color       = Colors.white
      ..style       = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap   = StrokeCap.round;

    canvas.drawCircle(Offset(cx, cy), r, trackPaint);

    const startAngle = -1.5707963; // -90°
    final sweepAngle = 2 * 3.14159265 * progress;

    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: r),
      startAngle,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.progress != progress;
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
<<<<<<< HEAD
=======
  final Color    iconColor;
  final Color    iconBg;
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
  final String   title;
  final String   subtitle;
  final VoidCallback onTap;

  const _ActionCard({
    required this.icon,
<<<<<<< HEAD
=======
    required this.iconColor,
    required this.iconBg,
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    final cs = Theme.of(context).colorScheme;
=======
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
<<<<<<< HEAD
          color:        cs.surface,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color:      kCardShadow,
              blurRadius: 10,
              offset:     const Offset(0, 3),
=======
          color:        kCardBg,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color:      kCardShadow,
              blurRadius: 10,
              offset:     Offset(0, 3),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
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
<<<<<<< HEAD
                color:        cs.primary.withValues(alpha: 0.12),
                borderRadius: AppRadius.smdRadius,
              ),
              child: Icon(icon, color: cs.primary, size: 24),
            ),
            AppSpacing.instance.verticalXL,
            Text(
              title,
              style: AppTextStyles.instance.titleMedium.copyWith(
                color: cs.onSurface,
              ),
            ),
            AppSpacing.instance.verticalXS,
            Text(
              subtitle,
              style: AppTextStyles.instance.labelSmall.copyWith(
                color: cs.onSurfaceVariant,
                fontSize: 11,
              ),
=======
                color:        iconBg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(height: 32),
            Text(
              title,
              style: const TextStyle(
                fontSize:   14,
                fontWeight: FontWeight.w700,
                color:      kTextPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 11, color: kTextSecondary),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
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
<<<<<<< HEAD
      default:        return const Color(0xFF9E9E9E);
=======
      default:        return kTextSecondary;
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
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
<<<<<<< HEAD
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color:        cs.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color:      kCardShadow,
            blurRadius: 10,
            offset:     const Offset(0, 3),
=======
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
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
          ),
        ],
      ),
      child: Row(
        children: [
          // ─── Icon Box ────────────────────────────
          Container(
            width:  54,
            height: 54,
            decoration: BoxDecoration(
<<<<<<< HEAD
              color:        cs.primary.withValues(alpha: 0.1),
              borderRadius: AppRadius.smdRadius,
            ),
            child: Icon(Icons.monitor_heart_outlined,
                color: cs.primary, size: 26),
=======
              color:        const Color(0xFFE3F2FD),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.monitor_heart_outlined,
                color: kPrimary, size: 26),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
          ),
          const SizedBox(width: 14),

          // ─── Info ────────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  scan.title,
<<<<<<< HEAD
                  style: AppTextStyles.instance.titleMedium.copyWith(
                    color: cs.onSurface,
=======
                  style: const TextStyle(
                    fontSize:   14,
                    fontWeight: FontWeight.w700,
                    color:      kTextPrimary,
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  scan.date,
<<<<<<< HEAD
                  style: AppTextStyles.instance.bodySmall.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
=======
                  style: const TextStyle(
                      fontSize: 12, color: kTextSecondary),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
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

          // ─── Arrow ──────────────────────────────
<<<<<<< HEAD
          Icon(Icons.chevron_right_rounded,
              color: cs.onSurfaceVariant, size: 22),
=======
          const Icon(Icons.chevron_right_rounded,
              color: kTextSecondary, size: 22),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
        ],
      ),
    );
  }
<<<<<<< HEAD
}
=======
}
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
