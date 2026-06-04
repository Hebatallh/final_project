import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:finalproject/features/auth/presentation/pages/login_page/login_page.dart';
import 'package:finalproject/core/theme/size_config.dart';
import 'package:finalproject/core/theme/theme_controller.dart';

// ─────────────────────────────────────────────
// COLORS
// ─────────────────────────────────────────────
class _C {
  static Color bg(BuildContext c) => Theme.of(c).scaffoldBackgroundColor;
  static Color white(BuildContext c) => Theme.of(c).colorScheme.surface;
  static Color dark(BuildContext c) => Theme.of(c).colorScheme.onSurface;
  static Color muted(BuildContext c) => Theme.of(c).colorScheme.onSurfaceVariant;
  static Color border(BuildContext c) => Theme.of(c).dividerColor;
  static Color cardBlue1(BuildContext c) => Theme.of(c).colorScheme.primary;
  static Color surface(BuildContext c) => Theme.of(c).colorScheme.surface;
  static Color red(BuildContext c) => Theme.of(c).colorScheme.error;
}

// ─────────────────────────────────────────────
// MODELS
// ─────────────────────────────────────────────
class SettingItem {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Color? iconColor;
  final VoidCallback onTap;

  const SettingItem({
    required this.icon,
    required this.title,
    this.subtitle,
    this.iconColor,
    required this.onTap,
  });
}

class StatItem {
  final String value;
  final String label;
  final bool highlighted;

  const StatItem({
    required this.value,
    required this.label,
    this.highlighted = false,
  });
}

class SettingsSection {
  final String label;
  final List<SettingItem> items;
  const SettingsSection({required this.label, required this.items});
}

// ─────────────────────────────────────────────
// CONTROLLER
// ─────────────────────────────────────────────
class ProfileController extends ChangeNotifier {

  // ─── Firebase User ───────────────────────────
  final User? _firebaseUser = FirebaseAuth.instance.currentUser;

  // ─── Guest Check ─────────────────────────────
  bool get isGuest =>
      _firebaseUser == null || _firebaseUser.isAnonymous;

  // ─── User Data من Firebase مباشرة ────────────
  String get userName {
    if (isGuest) return 'Guest User';
    return _firebaseUser?.displayName ??
        _firebaseUser?.email?.split('@').first ??
        'User';
  }

  String get userEmail {
    if (isGuest) return 'Not signed in';
    return _firebaseUser?.email ?? '';
  }

  String get userInitials {
    if (isGuest) return 'G';
    final name = userName;
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : 'U';
  }

  bool get isEmailVerified => _firebaseUser?.emailVerified ?? false;
  String get plan        => isGuest ? 'GUEST' : 'PREMIUM PLAN';
  String get memberSince => _getMemberSince();
  String get cacheSize   => '124 MB';
  String get appVersion  => '1.2.0 (Stable Build)';

  String _getMemberSince() {
    if (isGuest) return '';
    final created = _firebaseUser?.metadata.creationTime;
    if (created == null) return '';
    const months = ['Jan','Feb','Mar','Apr','May','Jun',
                    'Jul','Aug','Sep','Oct','Nov','Dec'];
    return 'Since ${months[created.month - 1]} ${created.year}';
  }

  // ─── Toggle State ────────────────────────────
  bool _notificationsOn = true;

  bool get notificationsOn => _notificationsOn;

  void toggleNotifications() { _notificationsOn = !_notificationsOn; notifyListeners(); }

  // ─── Stats ───────────────────────────────────
  List<StatItem> get stats => const [
    StatItem(value: '12', label: 'TOTAL\nSCANS'),
    StatItem(value: '85', label: 'HEALTH\nSCORE', highlighted: true),
    StatItem(value: '6',  label: 'MONTH\nSTREAK'),
  ];

  // ─── Settings Sections ───────────────────────
  List<SettingsSection> buildSections(BuildContext context) => [
    SettingsSection(label: 'ACCOUNT SETTINGS', items: [
      SettingItem(icon: Icons.person_outline_rounded,   title: 'Personal Information', subtitle: 'Name, email, phone',       onTap: () {}),
      SettingItem(icon: Icons.credit_card_rounded,      title: 'Subscription',         subtitle: 'Manage your current plan', onTap: () {}),
    ]),
    SettingsSection(label: 'PREFERENCES', items: [
      SettingItem(icon: Icons.shield_outlined,          title: 'Privacy & Security',   subtitle: 'Manage your private data', onTap: () {}),
    ]),
    SettingsSection(label: 'SUPPORT', items: [
      SettingItem(icon: Icons.help_outline_rounded,     title: 'Help Center',          subtitle: 'FAQs and guides',          onTap: () {}),
      SettingItem(icon: Icons.description_outlined,     title: 'Terms of Service',                                           onTap: () {}),
    ]),
    SettingsSection(label: 'CONNECTED APPS', items: [
      SettingItem(icon: Icons.watch_outlined,           title: 'Wearable Devices',     subtitle: 'Sync data from your watch',onTap: () {}),
      SettingItem(icon: Icons.favorite_outline_rounded, title: 'Apple Health / Google Fit', subtitle: 'Integrated health metrics', iconColor: _C.red(context), onTap: () {}),
    ]),
    SettingsSection(label: 'DATA MANAGEMENT', items: [
      SettingItem(icon: Icons.file_download_outlined,   title: 'Export Data (PDF/CSV)',                                      onTap: () {}),
      SettingItem(icon: Icons.delete_outline_rounded,   title: 'Clear Cache',                                               onTap: () {}),
    ]),
    SettingsSection(label: 'ABOUT', items: [
      SettingItem(icon: Icons.auto_awesome_rounded,     title: "What's New",                                                onTap: () {}),
      SettingItem(icon: Icons.policy_outlined,          title: 'Privacy Policy',                                            onTap: () {}),
    ]),
  ];

  // ─── Logout ──────────────────────────────────
  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
  }
}

// ─────────────────────────────────────────────
// SCREEN
// ─────────────────────────────────────────────
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProfileController(),
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(context.sp(20))),
        title: Text('Log Out',
            style: GoogleFonts.urbanist(fontWeight: FontWeight.bold)),
        content: Text('Are you sure you want to log out?',
            style: GoogleFonts.urbanist(color: _C.muted(context))),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: GoogleFonts.urbanist(color: _C.muted(context))),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await context.read<ProfileController>().logout();
              if (context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const SignInPage()),
                  (route) => false,
                );
              }
            },
            child: Text('Log Out',
                style: GoogleFonts.urbanist(
                    color: _C.red(context), fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<ProfileController>();

    return Scaffold(
      backgroundColor: _C.bg(context),
      body: Stack(
        children: [
          const _Background(),
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(context.sp(16), 0, context.sp(16), context.sp(16)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── Header ───────────────────────
                        const _ProfileHeader(),
                        SizedBox(height: context.sp(16)),

                        // ── Guest Banner ─────────────────
                        if (ctrl.isGuest) ...[
                          _GuestBanner(),
                          SizedBox(height: context.sp(16)),
                        ],

                        // ── Stats ─────────────────────────
                        if (!ctrl.isGuest) ...[
                          _StatsRow(stats: ctrl.stats),
                          SizedBox(height: context.sp(14)),
                          const _HealthSummaryCard(),
                          SizedBox(height: context.sp(20)),
                        ],

                        // ── Settings (للجميع) ─────────────
                        ...ctrl.buildSections(context).asMap().entries.map((entry) {
                          final section = entry.value;
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Account Settings: نضيف Toggles يدوياً
                              if (section.label == 'ACCOUNT SETTINGS') ...[
                                _SectionLabel(section.label),
                                _SettingsCard(children: [
                                  _SettingsTile(item: section.items[0]),
                                  const _Divider(),
                                  _SettingsTile(item: section.items[1]),
                                  const _Divider(),
                                  _ToggleTile(
                                    icon: Icons.notifications_none_rounded,
                                    title: 'Notifications',
                                    value: ctrl.notificationsOn,
                                    onChanged: (_) => ctrl.toggleNotifications(),
                                  ),
                                ]),
                              ] else if (section.label == 'PREFERENCES') ...[
                                _SectionLabel(section.label),
                                _SettingsCard(children: [
                                  _ToggleTile(
                                    icon: Icons.dark_mode_outlined,
                                    title: 'Dark Mode',
                                    value: ThemeController.isDark,
                                    onChanged: (_) => ThemeController.toggle(),
                                  ),
                                  const _Divider(),
                                  _SettingsTile(item: section.items[0]),
                                ]),
                              ] else ...[
                                _SectionLabel(section.label),
                                _SettingsCard(
                                  children: section.items
                                      .expand((item) => [
                                            _SettingsTile(item: item),
                                            if (item != section.items.last)
                                              const _Divider(),
                                          ])
                                      .toList(),
                                ),
                              ],
                              SizedBox(height: context.sp(20)),
                            ],
                          );
                        }),

                        // ── Log Out / Sign In ─────────────
                        if (!ctrl.isGuest) ...[
                          GestureDetector(
                            onTap: () => _showLogoutDialog(context),
                            child: Center(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.logout_rounded, color: _C.red(context), size: context.sp(18)),
                                  SizedBox(width: context.sp(6)),
                                  Text('Log Out',
                                      style: GoogleFonts.urbanist(
                                          fontSize: context.sp(15),
                                          fontWeight: FontWeight.w700,
                                          color: _C.red(context))),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: context.sp(12)),
                          GestureDetector(
                            onTap: () {},
                            child: Center(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.delete_forever_rounded, color: _C.muted(context), size: context.sp(14)),
                                  SizedBox(width: context.sp(4)),
                                  Text('Delete Account',
                                      style: GoogleFonts.urbanist(
                                          fontSize: context.sp(12),
                                          color: _C.muted(context),
                                          fontWeight: FontWeight.w500)),
                                ],
                              ),
                            ),
                          ),
                        ],

                        SizedBox(height: context.sp(12)),
                        Center(
                          child: Text('SPINE SCIENCE',
                              style: GoogleFonts.urbanist(
                                  fontSize: context.sp(10),
                                  color: _C.muted(context).withValues(alpha: 0.6),
                                  letterSpacing: 2,
                                  fontWeight: FontWeight.w600)),
                        ),
                        SizedBox(height: context.sp(16)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// GUEST BANNER
// ─────────────────────────────────────────────
class _GuestBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.sp(20)),
      decoration: BoxDecoration(
        color: _C.surface(context),
        borderRadius: BorderRadius.circular(context.sp(20)),
        border: Border.all(color: _C.border(context)),
        boxShadow: [
          BoxShadow(color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.04), blurRadius: context.sp(12), offset: Offset(0, context.sp(4))),
          BoxShadow(color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.03), blurRadius: context.sp(4), offset: Offset(0, context.sp(1))),
        ],
      ),
      child: Column(
        children: [
          Icon(Icons.lock_outline_rounded, size: context.sp(40), color: _C.cardBlue1(context)),
          SizedBox(height: context.sp(12)),
          Text(
            'You\'re browsing as a Guest',
            style: GoogleFonts.urbanist(
                fontSize: context.sp(15), fontWeight: FontWeight.bold, color: _C.muted(context),),
          ),
          SizedBox(height: context.sp(6)),
          Text(
            'Sign in to access your full profile,\nhealth history and personalized plan.',
            textAlign: TextAlign.center,
            style: GoogleFonts.urbanist(fontSize: context.sp(12), color: _C.muted(context)),
          ),
          SizedBox(height: context.sp(16)),
          // ── Sign In Button ──────────────────
          GestureDetector(
            onTap: () => Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const SignInPage()),
              (route) => false,
            ),
            child: Container(
              width: double.infinity,
              height: context.sp(48),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Theme.of(context).colorScheme.primary.withValues(alpha: 0.8), _C.cardBlue1(context)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(context.sp(18)),
              ),
              child: Center(
                child: Text(
                  'Sign In / Create Account',
                  style: GoogleFonts.urbanist(
                      fontSize: context.sp(14),
                      fontWeight: FontWeight.w700,
                      color: _C.white(context)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// PROFILE HEADER
// ─────────────────────────────────────────────
class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ctrl = context.watch<ProfileController>();

    return Container(
      padding: EdgeInsets.all(context.sp(16)),
      decoration: BoxDecoration(
       gradient: LinearGradient(
                colors: [
              cs.primary.withValues(alpha: 0.8),
              cs.primary.withValues(alpha: 0.4),
                   ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
                   ),
        borderRadius: BorderRadius.circular(context.sp(12)),
        boxShadow: [
          BoxShadow(color: cs.primary.withValues(alpha: 0.3), blurRadius: context.sp(20), offset: Offset(0, context.sp(8))),
          BoxShadow(color: cs.primary.withValues(alpha: 0.12), blurRadius: context.sp(6), offset: Offset(0, context.sp(2))),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text('Profile',
                  style: GoogleFonts.urbanist(
                      fontSize: context.sp(24), fontWeight: FontWeight.bold, color: cs.onPrimary)),
              const Spacer(),
              Container(
                width: context.sp(38), height: context.sp(38),
                decoration: BoxDecoration(
                    color: cs.onPrimary.withValues(alpha: 0.12),
                    shape: BoxShape.circle),
                child: Icon(Icons.settings_rounded, color: cs.onPrimary, size: context.sp(20)),
              ),
            ],
          ),
          SizedBox(height: context.sp(16)),
          Container(
              padding: EdgeInsets.all(context.sp(16)),
  decoration: BoxDecoration(
    color: cs.surface,
    borderRadius: BorderRadius.circular(context.sp(18)),
    boxShadow: [
      BoxShadow(color: cs.shadow.withValues(alpha: 0.08), blurRadius: context.sp(20), offset: Offset(0, context.sp(8))),
      BoxShadow(color: cs.shadow.withValues(alpha: 0.04), blurRadius: context.sp(6), offset: Offset(0, context.sp(2))),
    ],
  ),
  child: Row(
              children: [
                // Avatar
                Container(
                  width: context.sp(60), height: context.sp(60),
                  decoration: BoxDecoration(
  color: cs.primary.withValues(alpha: 0.15),
  borderRadius: BorderRadius.circular(context.sp(16)),
),
                  child: Center(
                    child: Text(ctrl.userInitials,
                        style: GoogleFonts.urbanist(
                            fontSize: context.sp(18), fontWeight: FontWeight.bold, color: cs.primary)),
                  ),
                ),
                SizedBox(width: context.sp(12)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(ctrl.userName,
                          style: GoogleFonts.urbanist(
                              fontSize: context.sp(18), fontWeight: FontWeight.bold, color: cs.onSurface)),
                      SizedBox(height: context.sp(2)),
                      Text(ctrl.userEmail,
                          style: GoogleFonts.urbanist(
                              fontSize: context.sp(13), color: cs.onSurface.withValues(alpha: 0.8))),
                      SizedBox(height: context.sp(6)),
                      Row(
                        children: [
                          Container(
                            width: context.sp(7), height: context.sp(7),
                            decoration: BoxDecoration(
                              color: ctrl.isGuest ? cs.onSurfaceVariant : cs.tertiary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: context.sp(5)),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: context.sp(8), vertical: context.sp(3)),
                            decoration: BoxDecoration(
                              color: cs.primaryContainer.withValues(alpha: 0.5),
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Text(ctrl.plan,
                                style: GoogleFonts.urbanist(
                                    fontSize: context.sp(9), fontWeight: FontWeight.bold,
                                    color: cs.primary, letterSpacing: 0.5)),
                          ),
                          if (ctrl.memberSince.isNotEmpty) ...[
                            SizedBox(width: context.sp(6)),
                            Text(ctrl.memberSince,
                                style: GoogleFonts.urbanist(
                                    fontSize: context.sp(9), color:  _C.muted(context).withValues(alpha: 0.7))),
                          ],
                        ],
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
  }
}

// ─────────────────────────────────────────────
// STATS ROW
// ─────────────────────────────────────────────
class _StatsRow extends StatelessWidget {
  final List<StatItem> stats;
  const _StatsRow({required this.stats});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: context.sp(14)),
      decoration: BoxDecoration(
        color: _C.surface(context),
        borderRadius: BorderRadius.circular(context.sp(20)),
        border: Border.all(color: _C.border(context)),
        boxShadow: [
          BoxShadow(color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.04), blurRadius: context.sp(12), offset: Offset(0, context.sp(4))),
          BoxShadow(color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.03), blurRadius: context.sp(4), offset: Offset(0, context.sp(1))),
        ],
      ),
      child: Row(
        children: stats.expand((s) => [
          _StatCell(item: s),
          if (s != stats.last) Container(width: 1, height: context.sp(40), color: _C.border(context)),
        ]).toList(),
      ),
    );
  }
}

class _StatCell extends StatelessWidget {
  final StatItem item;
  const _StatCell({required this.item});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Expanded(
      child: Container(
        padding: item.highlighted ? EdgeInsets.symmetric(vertical: context.sp(8)) : EdgeInsets.zero,
        decoration: item.highlighted
            ? BoxDecoration(
                gradient: LinearGradient(
                    colors: [cs.primary, cs.secondary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(context.sp(14)))
            : null,
        child: Column(
          children: [
            Text(item.value,
                style: GoogleFonts.urbanist(
                    fontSize: context.sp(26),
                    fontWeight: FontWeight.bold,
                    color: item.highlighted ? _C.white(context) : _C.dark(context))),
            SizedBox(height: context.sp(2)),
            Text(item.label,
                textAlign: TextAlign.center,
                style: GoogleFonts.urbanist(
                    fontSize: context.sp(9),
                    fontWeight: FontWeight.w600,
                    color: item.highlighted ? _C.white(context).withValues(alpha: 0.85) : _C.muted(context),
                    letterSpacing: 0.4)),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// HEALTH SUMMARY CARD
// ─────────────────────────────────────────────
class _HealthSummaryCard extends StatelessWidget {
  const _HealthSummaryCard();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: EdgeInsets.all(context.sp(16)),
        decoration: BoxDecoration(
          gradient: LinearGradient(
              colors: [cs.primary.withValues(alpha: 0.8), cs.primary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(context.sp(18)),
          boxShadow: [
            BoxShadow(color: cs.primary.withValues(alpha: 0.3), blurRadius: context.sp(16), offset: Offset(0, context.sp(6))),
            BoxShadow(color: cs.primary.withValues(alpha: 0.12), blurRadius: context.sp(6), offset: Offset(0, context.sp(2))),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: context.sp(42), height: context.sp(42),
              decoration: BoxDecoration(
                  color: cs.onPrimary.withValues(alpha: 0.12), shape: BoxShape.circle),
              child: Icon(Icons.bolt_rounded, color: cs.onPrimary, size: context.sp(24)),
            ),
            SizedBox(width: context.sp(12)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Health Summary Report',
                      style: GoogleFonts.urbanist(
                          fontSize: context.sp(14), fontWeight: FontWeight.bold, color: cs.onPrimary)),
                  SizedBox(height: context.sp(2)),
                  Text('Detailed spine health history',
                      style: GoogleFonts.urbanist(
                          fontSize: context.sp(11), color: cs.onPrimary.withValues(alpha: 0.8))),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: cs.onPrimary, size: context.sp(22)),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SHARED WIDGETS
// ─────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: context.sp(4), bottom: context.sp(8)),
      child: Text(text,
          style: GoogleFonts.urbanist(
              fontSize: context.sp(10), fontWeight: FontWeight.w700,
              color: _C.muted(context), letterSpacing: 1.2)),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;
  const _SettingsCard({required this.children});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: _C.surface(context),
        borderRadius: BorderRadius.circular(context.sp(18)),
        border: Border.all(color: _C.border(context)),
        boxShadow: [
          BoxShadow(color: cs.shadow.withValues(alpha: 0.04), blurRadius: context.sp(12), offset: Offset(0, context.sp(4))),
          BoxShadow(color: cs.shadow.withValues(alpha: 0.03), blurRadius: context.sp(4), offset: Offset(0, context.sp(1))),
        ],
      ),
      child: Column(children: children),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final SettingItem item;
  const _SettingsTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: item.onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.sp(16), vertical: context.sp(13)),
        child: Row(
          children: [
            Container(
              width: context.sp(38), height: context.sp(38),
              decoration: BoxDecoration(
                color: (item.iconColor ?? _C.cardBlue1(context)).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(context.sp(10)),
              ),
              child: Icon(item.icon, size: context.sp(18), color: item.iconColor ?? _C.cardBlue1(context)),
            ),
            SizedBox(width: context.sp(12)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title,
                      style: GoogleFonts.urbanist(
                          fontSize: context.sp(14), fontWeight: FontWeight.w600, color: _C.dark(context))),
                  if (item.subtitle != null) ...[
                    SizedBox(height: context.sp(2)),
                    Text(item.subtitle!,
                        style: GoogleFonts.urbanist(fontSize: context.sp(11), color: _C.muted(context))),
                  ],
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: context.sp(18), color: _C.muted(context)),
          ],
        ),
      ),
    );
  }
}

class _ToggleTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.sp(16), vertical: context.sp(8)),
      child: Row(
        children: [
          Container(
            width: context.sp(38), height: context.sp(38),
            decoration: BoxDecoration(
              color: _C.cardBlue1(context).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(context.sp(10)),
            ),
            child: Icon(icon, size: context.sp(18), color: _C.cardBlue1(context)),
          ),
          SizedBox(width: context.sp(12)),
          Expanded(
            child: Text(title,
                style: GoogleFonts.urbanist(
                    fontSize: context.sp(14), fontWeight: FontWeight.w600, color: _C.dark(context))),
          ),
          CupertinoSwitch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: _C.cardBlue1(context),
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Divider(height: 1, indent: context.sp(66), endIndent: context.sp(16), color: _C.border(context));
  }
}

// ─────────────────────────────────────────────
// BOTTOM NAV
// ─────────────────────────────────────────────
// ─────────────────────────────────────────────
// BACKGROUND
// ─────────────────────────────────────────────
class _Background extends StatelessWidget {
  const _Background();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF0F8FF), Color(0xFFEDE8FF), Color(0xFFEEF8FF)],
        ),
      ),
    );
  }
}