// lib/features/home/presentation/pages/home_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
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
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  int _currentNavIndex = 0;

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
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor:           Colors.transparent,
        statusBarIconBrightness:  Brightness.light,
      ),
    );

    return ChangeNotifierProvider(
      create: (_) => HomeController(),
      child: Scaffold(
        backgroundColor: kBg,
        extendBody: true,
        body: FadeTransition(
          opacity:  _heroFade,
          child:    SlideTransition(
            position: _heroSlide,
            child:    _buildBody(),
          ),
        ),
        bottomNavigationBar: AppBottomNavBar(
          currentIndex: _currentNavIndex,
          onTap: (i) => setState(() => _currentNavIndex = i),
        ),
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

              const SizedBox(height: 20),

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
        color:        Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.15), width: 0.5),
      ),
      child: Row(
        children: [
          // ─── Score Info ──────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Spine Health Score',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 8),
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
                    const SizedBox(width: 4),
                    const Text(
                      '/100',
                      style: TextStyle(color: Colors.white54, fontSize: 15),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.trending_up_rounded,
                        color: Colors.white70, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      '+${_scoreDelta.toStringAsFixed(0)}%  from last month',
                      style: const TextStyle(
                          color: Colors.white70, fontSize: 12),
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

  // ─── Recent Analysis header ───────────────────────────
  Widget _buildRecentAnalysisHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _sectionTitle('Recent Analysis'),
        GestureDetector(
          onTap: () {},
          child: Row(
            children: const [
              Text(
                'View All',
                style: TextStyle(
                  color:      kPrimary,
                  fontSize:   13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 2),
              Icon(Icons.chevron_right_rounded, color: kPrimary, size: 18),
            ],
          ),
        ),
      ],
    );
  }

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
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width:  40,
            height: 40,
            decoration: BoxDecoration(
              color:        Colors.white.withOpacity(0.7),
              borderRadius: BorderRadius.circular(12),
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
                  'Take regular breaks to stretch your spine. Stand up every 30 minutes when sitting for extended periods.',
                  style: TextStyle(
                    color:      Color(0xFF1565C0),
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
      style: const TextStyle(
        fontSize:    16,
        fontWeight:  FontWeight.w700,
        color:       kTextPrimary,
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
            color:        Colors.white.withOpacity(0.15),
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
          style: const TextStyle(
            color:      Colors.white,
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
      ..color       = Colors.white.withOpacity(0.2)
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
  final Color    iconColor;
  final Color    iconBg;
  final String   title;
  final String   subtitle;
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
        padding: const EdgeInsets.all(16),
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
          // ─── Icon Box ────────────────────────────
          Container(
            width:  54,
            height: 54,
            decoration: BoxDecoration(
              color:        const Color(0xFFE3F2FD),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.monitor_heart_outlined,
                color: kPrimary, size: 26),
          ),
          const SizedBox(width: 14),

          // ─── Info ────────────────────────────────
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

          // ─── Arrow ──────────────────────────────
          const Icon(Icons.chevron_right_rounded,
              color: kTextSecondary, size: 22),
        ],
      ),
    );
  }
}