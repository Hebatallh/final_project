import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:finalproject/features/auth/presentation/pages/login_page/login_page.dart';
import 'package:finalproject/features/auth/presentation/pages/progress_tracking_screen.dart';
import 'package:finalproject/features/auth/presentation/pages/recommendations_screen.dart';
import 'package:finalproject/core/theme/size_config.dart';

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
  static Color purple(BuildContext c) => Theme.of(c).colorScheme.secondary;
  static Color surface(BuildContext c) => Theme.of(c).colorScheme.surface.withValues(alpha: 0.83);
  static Color green(BuildContext c) => Theme.of(c).colorScheme.tertiary;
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
  const StatItem({required this.value, required this.label, this.highlighted = false});
}

class SettingsSection {
  final String label;
  final List<SettingItem> items;
  const SettingsSection({required this.label, required this.items});
}

// ─────────────────────────────────────────────
// CONTROLLER — نفس نمط LoginController تماماً
// ─────────────────────────────────────────────
class ProfileController extends ChangeNotifier {

  final User? _user = FirebaseAuth.instance.currentUser;

  // ─── Guest ───────────────────────────────────
  bool get isGuest => _user == null || (_user.isAnonymous);

  // ─── User Data من Firebase ───────────────────
  String get userName {
    if (isGuest) return 'Guest User';
    return _user?.displayName ??
        _user?.email?.split('@').first ??
        'User';
  }

  String get userEmail => isGuest ? 'Not signed in' : (_user?.email ?? '');

  String get userInitials {
    if (isGuest) return 'G';
    final parts = userName.trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return userName.isNotEmpty ? userName[0].toUpperCase() : 'U';
  }

  String get plan => isGuest ? 'GUEST' : 'PREMIUM PLAN';

  String get memberSince {
    if (isGuest) return '';
    final created = _user?.metadata.creationTime;
    if (created == null) return '';
    const months = ['Jan','Feb','Mar','Apr','May','Jun',
                    'Jul','Aug','Sep','Oct','Nov','Dec'];
    return 'Since ${months[created.month - 1]} ${created.year}';
  }

  // ─── Toggles ─────────────────────────────────
  bool _notificationsOn = true;
  bool _darkMode        = false;

  bool get notificationsOn => _notificationsOn;
  bool get darkMode        => _darkMode;

  void toggleNotifications() {
    _notificationsOn = !_notificationsOn;
    notifyListeners();
  }

  void toggleDarkMode() {
    _darkMode = !_darkMode;
    notifyListeners();
  }

  // ─── Stats ───────────────────────────────────
  List<StatItem> get stats => const [
    StatItem(value: '12', label: 'TOTAL\nSCANS'),
    StatItem(value: '85', label: 'HEALTH\nSCORE', highlighted: true),
    StatItem(value: '6',  label: 'MONTH\nSTREAK'),
  ];

  // ─── Settings ────────────────────────────────
  List<SettingsSection> get sections => [
    SettingsSection(label: 'ACCOUNT SETTINGS', items: [
      SettingItem(icon: Icons.person_outline_rounded,   title: 'Personal Information', subtitle: 'Name, email, phone',        onTap: () {}),
      SettingItem(icon: Icons.credit_card_rounded,      title: 'Subscription',         subtitle: 'Manage your current plan',  onTap: () {}),
    ]),
    SettingsSection(label: 'PREFERENCES', items: [
      SettingItem(icon: Icons.shield_outlined,          title: 'Privacy & Security',   subtitle: 'Manage your private data',  onTap: () {}),
    ]),
    SettingsSection(label: 'SUPPORT', items: [
      SettingItem(icon: Icons.help_outline_rounded,     title: 'Help Center',          subtitle: 'FAQs and guides',           onTap: () {}),
      SettingItem(icon: Icons.description_outlined,     title: 'Terms of Service',                                            onTap: () {}),
    ]),
    SettingsSection(label: 'CONNECTED APPS', items: [
      SettingItem(icon: Icons.watch_outlined,           title: 'Wearable Devices',     subtitle: 'Sync data from your watch', onTap: () {}),
      SettingItem(icon: Icons.favorite_outline_rounded, title: 'Apple Health / Google Fit', subtitle: 'Integrated health metrics', iconColor: Colors.red, onTap: () {}),
    ]),
    SettingsSection(label: 'DATA MANAGEMENT', items: [
      SettingItem(icon: Icons.file_download_outlined,   title: 'Export Data (PDF/CSV)',                                       onTap: () {}),
      SettingItem(icon: Icons.delete_outline_rounded,   title: 'Clear Cache',                                                 onTap: () {}),
    ]),
    SettingsSection(label: 'ABOUT', items: [
      SettingItem(icon: Icons.auto_awesome_rounded,     title: "What's New",                                                  onTap: () {}),
      SettingItem(icon: Icons.policy_outlined,          title: 'Privacy Policy',                                              onTap: () {}),
    ]),
  ];

  // ─── Logout ──────────────────────────────────
  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
    notifyListeners();
  }
}

// ─────────────────────────────────────────────
// SCREEN — نفس نمط SignInPage تماماً
// ─────────────────────────────────────────────
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ProfileController>(
      create: (_) => ProfileController(),
      child: const _ProfileView(),
    );
  }
}

// ─────────────────────────────────────────────
// VIEW — نفس نمط LoginView تماماً
// ─────────────────────────────────────────────
class _ProfileView extends StatelessWidget {
  const _ProfileView();

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Log Out',
            style: GoogleFonts.urbanist(fontWeight: FontWeight.w800)),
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
                    color: Colors.red, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // نفس نمط Consumer في LoginView
    return Consumer<ProfileController>(
      builder: (context, ctrl, child) {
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
                            _ProfileHeader(ctrl: ctrl),
                            SizedBox(height: context.sp(16)),

                            if (ctrl.isGuest) ...[
                              _GuestBanner(
                                onSignIn: () => Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(builder: (_) => const SignInPage()),
                                  (route) => false,
                                ),
                              ),
                              SizedBox(height: context.sp(16)),
                            ],

                            if (!ctrl.isGuest) ...[
                              _StatsRow(stats: ctrl.stats),
                              SizedBox(height: context.sp(14)),
                              const _HealthSummaryCard(),
                              SizedBox(height: context.sp(20)),
                            ],

                            ...ctrl.sections.map((section) => _buildSection(context, section, ctrl)),

                            if (!ctrl.isGuest) ...[
                              GestureDetector(
                                onTap: () => _showLogoutDialog(context),
                                child: Center(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.logout_rounded, color: Colors.red, size: context.sp(18)),
                                      SizedBox(width: context.sp(6)),
                                      Text('Log Out',
                                          style: GoogleFonts.urbanist(
                                              fontSize: context.sp(15), fontWeight: FontWeight.w700, color: Colors.red)),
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
                                              fontSize: context.sp(12), color: _C.muted(context), fontWeight: FontWeight.w500)),
                                    ],
                                  ),
                                ),
                              ),
                            ],

                            SizedBox(height: context.sp(12)),
                            Center(
                              child: Text('SPINE SCIENCE',
                                  style: GoogleFonts.urbanist(
                                      fontSize: context.sp(9),
                                      color: _C.muted(context).withValues(alpha: 0.6),
                                      letterSpacing: 2,
                                      fontWeight: FontWeight.w600)),
                            ),
                            SizedBox(height: context.sp(16)),
                          ],
                        ),
                      ),
                    ),
                    const _BottomNav(),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSection(BuildContext context, SettingsSection section, ProfileController ctrl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
              value: ctrl.darkMode,
              onChanged: (_) => ctrl.toggleDarkMode(),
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
                      if (item != section.items.last) const _Divider(),
                    ])
                .toList(),
          ),
        ],
        const SizedBox(height: 20),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// PROFILE HEADER
// ─────────────────────────────────────────────
class _ProfileHeader extends StatelessWidget {
  final ProfileController ctrl;
  const _ProfileHeader({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [_C.cardBlue1(context).withValues(alpha: 0.8), _C.cardBlue1(context)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: _C.cardBlue1(context).withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 8)),
          BoxShadow(color: _C.cardBlue1(context).withValues(alpha: 0.12), blurRadius: 6, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text('Profile', style: GoogleFonts.urbanist(fontSize: 22, fontWeight: FontWeight.w800, color: _C.white(context))),
              const Spacer(),
              Container(
                width: 38, height: 38,
                decoration: BoxDecoration(color: _C.white(context).withValues(alpha: 0.15), shape: BoxShape.circle),
                child: Icon(Icons.settings_rounded, color: _C.white(context), size: 20),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: _C.white(context).withValues(alpha: 0.15), borderRadius: BorderRadius.circular(16)),
            child: Row(
              children: [
                Container(
                  width: 52, height: 52,
                  decoration: BoxDecoration(color: _C.white(context).withValues(alpha: 0.25), borderRadius: BorderRadius.circular(14)),
                  child: Center(child: Text(ctrl.userInitials, style: GoogleFonts.urbanist(fontSize: 18, fontWeight: FontWeight.w800, color: _C.white(context)))),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(ctrl.userName, style: GoogleFonts.urbanist(fontSize: 16, fontWeight: FontWeight.w800, color: _C.white(context))),
                      const SizedBox(height: 2),
                      Text(ctrl.userEmail, style: GoogleFonts.urbanist(fontSize: 11, color: _C.white(context).withValues(alpha: 0.8))),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Container(width: 7, height: 7, decoration: BoxDecoration(color: ctrl.isGuest ? _C.muted(context) : _C.green(context), shape: BoxShape.circle)),
                          const SizedBox(width: 5),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(color: _C.white(context).withValues(alpha: 0.2), borderRadius: BorderRadius.circular(100)),
                            child: Text(ctrl.plan, style: GoogleFonts.urbanist(fontSize: 9, fontWeight: FontWeight.w800, color: _C.white(context), letterSpacing: 0.5)),
                          ),
                          if (ctrl.memberSince.isNotEmpty) ...[
                            const SizedBox(width: 6),
                            Text(ctrl.memberSince, style: GoogleFonts.urbanist(fontSize: 9, color: _C.white(context).withValues(alpha: 0.7))),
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
// GUEST BANNER
// ─────────────────────────────────────────────
class _GuestBanner extends StatelessWidget {
  final VoidCallback onSignIn;
  const _GuestBanner({required this.onSignIn});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: _C.surface(context), borderRadius: BorderRadius.circular(20), border: Border.all(color: _C.border(context)), boxShadow: [
        BoxShadow(color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.04), blurRadius: 12, offset: const Offset(0, 4)),
        BoxShadow(color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.03), blurRadius: 4, offset: const Offset(0, 1)),
      ]),
      child: Column(
        children: [
          Icon(Icons.lock_outline_rounded, size: 40, color: _C.cardBlue1(context)),
          const SizedBox(height: 12),
          Text("You're browsing as a Guest", style: GoogleFonts.urbanist(fontSize: 15, fontWeight: FontWeight.w800, color: _C.dark(context))),
          const SizedBox(height: 6),
          Text('Sign in to access your full profile,\nhealth history and personalized plan.',
              textAlign: TextAlign.center,
              style: GoogleFonts.urbanist(fontSize: 12, color: _C.muted(context))),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: onSignIn,
            child: Container(
              width: double.infinity, height: 48,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [Color(0xFF1A3A8F), _C.cardBlue1(context)], begin: Alignment.centerLeft, end: Alignment.centerRight),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(child: Text('Sign In / Create Account', style: GoogleFonts.urbanist(fontSize: 14, fontWeight: FontWeight.w700, color: _C.white(context)))),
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
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(color: _C.surface(context), borderRadius: BorderRadius.circular(20), border: Border.all(color: _C.border(context)), boxShadow: [
        BoxShadow(color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.04), blurRadius: 12, offset: const Offset(0, 4)),
        BoxShadow(color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.03), blurRadius: 4, offset: const Offset(0, 1)),
      ]),
      child: Row(
        children: stats.expand((s) => [
          _StatCell(item: s),
          if (s != stats.last) Container(width: 1, height: 40, color: _C.border(context)),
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
    return Expanded(
      child: Container(
        padding: item.highlighted ? const EdgeInsets.symmetric(vertical: 8) : EdgeInsets.zero,
        decoration: item.highlighted
            ? BoxDecoration(gradient: LinearGradient(colors: [_C.cardBlue1(context), _C.purple(context)], begin: Alignment.topLeft, end: Alignment.bottomRight), borderRadius: BorderRadius.circular(14))
            : null,
        child: Column(
          children: [
            Text(item.value, style: GoogleFonts.urbanist(fontSize: 26, fontWeight: FontWeight.w800, color: item.highlighted ? _C.white(context) : _C.dark(context))),
            const SizedBox(height: 2),
            Text(item.label, textAlign: TextAlign.center, style: GoogleFonts.urbanist(fontSize: 9, fontWeight: FontWeight.w600, color: item.highlighted ? _C.white(context).withValues(alpha: 0.85) : _C.muted(context), letterSpacing: 0.4)),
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
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Color(0xFF1A3A8F), _C.cardBlue1(context)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: _C.cardBlue1(context).withValues(alpha: 0.3), blurRadius: 16, offset: const Offset(0, 6))],
      ),
      child: Row(
        children: [
          Container(width: 42, height: 42, decoration: BoxDecoration(color: _C.white(context).withValues(alpha: 0.15), shape: BoxShape.circle), child: Icon(Icons.bolt_rounded, color: _C.white(context), size: 24)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Health Summary Report', style: GoogleFonts.urbanist(fontSize: 14, fontWeight: FontWeight.w800, color: _C.white(context))),
                const SizedBox(height: 2),
                Text('Detailed spine health history', style: GoogleFonts.urbanist(fontSize: 11, color: _C.white(context).withValues(alpha: 0.8))),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: _C.white(context), size: 22),
        ],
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
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(text, style: GoogleFonts.urbanist(fontSize: 10, fontWeight: FontWeight.w700, color: _C.muted(context), letterSpacing: 1.2)),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;
  const _SettingsCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: _C.surface(context), borderRadius: BorderRadius.circular(18), border: Border.all(color: _C.border(context)), boxShadow: [
        BoxShadow(color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.04), blurRadius: 12, offset: const Offset(0, 4)),
        BoxShadow(color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.03), blurRadius: 4, offset: const Offset(0, 1)),
      ]),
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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        child: Row(
          children: [
            Container(
              width: 38, height: 38,
              decoration: BoxDecoration(color: (item.iconColor ?? _C.cardBlue1(context)).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
              child: Icon(item.icon, size: 18, color: item.iconColor ?? _C.cardBlue1(context)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: GoogleFonts.urbanist(fontSize: 14, fontWeight: FontWeight.w600, color: _C.dark(context))),
                  if (item.subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(item.subtitle!, style: GoogleFonts.urbanist(fontSize: 11, color: _C.muted(context))),
                  ],
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 18, color: _C.muted(context)),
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

  const _ToggleTile({required this.icon, required this.title, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(width: 38, height: 38, decoration: BoxDecoration(color: _C.cardBlue1(context).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)), child: Icon(icon, size: 18, color: _C.cardBlue1(context))),
          const SizedBox(width: 12),
          Expanded(child: Text(title, style: GoogleFonts.urbanist(fontSize: 14, fontWeight: FontWeight.w600, color: _C.dark(context)))),
          CupertinoSwitch(value: value, onChanged: onChanged, activeTrackColor: _C.cardBlue1(context)),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) => Divider(height: 1, indent: 66, endIndent: 16, color: _C.border(context));
}

// ─────────────────────────────────────────────
// BOTTOM NAV
// ─────────────────────────────────────────────
class _BottomNav extends StatelessWidget {
  const _BottomNav();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: context.sp(20), vertical: 6),
          decoration: BoxDecoration(color: _C.white(context).withValues(alpha: 0.88), border: Border(top: BorderSide(color: _C.border(context)))),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _NavItem(icon: Icons.home_rounded,           label: 'Home',    active: false, onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const RecommendationsScreen()))),
              _NavItem(icon: Icons.fitness_center_rounded, label: 'Recommendation', active: false, onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const RecommendationsScreen()))),
              GestureDetector(onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const ProgressTrackingScreen())), child: _ScanButton()),
              _NavItem(icon: Icons.bar_chart_rounded,      label: 'Progress',active: false, onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const ProgressTrackingScreen()))),
              _NavItem(icon: Icons.person_rounded,         label: 'Profile', active: true,  onTap: () {}),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavItem({required this.icon, required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: context.sp(22), color: active ? _C.cardBlue1(context) : _C.muted(context)),
          SizedBox(height: context.sp(3)),
          Text(label, style: GoogleFonts.urbanist(fontSize: context.sp(11), fontWeight: active ? FontWeight.w700 : FontWeight.w500, color: active ? _C.cardBlue1(context) : _C.muted(context))),
        ],
      ),
    );
  }
}

class _ScanButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: context.sp(40), height: context.sp(40),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(context.sp(14)), gradient: LinearGradient(colors: [_C.cardBlue1(context), _C.purple(context)], begin: Alignment.topLeft, end: Alignment.bottomRight)),
          child: Icon(Icons.document_scanner_rounded, color: _C.white(context), size: context.sp(20)),
        ),
        SizedBox(height: context.sp(3)),
        Text('Scan', style: GoogleFonts.urbanist(fontSize: context.sp(11), color: _C.muted(context), fontWeight: FontWeight.w500)),
      ],
    );
  }
}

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