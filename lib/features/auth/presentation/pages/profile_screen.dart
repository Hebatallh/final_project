import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
<<<<<<< HEAD
import 'package:firebase_auth/firebase_auth.dart';
=======
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
import 'package:finalproject/features/auth/presentation/pages/login_page/login_page.dart';
import 'package:finalproject/core/theme/size_config.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/core/theme/theme_controller.dart';
<<<<<<< HEAD
import 'package:finalproject/core/theme/theme_ripple_switcher.dart';
import 'package:finalproject/shared/widgets/backgrounds/background_gradient.dart';
import 'package:finalproject/shared/widgets/buttons/app_bottom_nav.dart';
import 'package:finalproject/shared/widgets/pages/base_page.dart';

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

class ProfileController extends ChangeNotifier {
  final User? _firebaseUser = FirebaseAuth.instance.currentUser;

  bool get isGuest => _firebaseUser == null || _firebaseUser.isAnonymous;
  String get userName => isGuest
      ? 'Guest User'
      : _firebaseUser?.displayName ??
            _firebaseUser?.email?.split('@').first ??
            'User';
  String get userEmail =>
      isGuest ? 'Not signed in' : _firebaseUser?.email ?? '';
  String get userInitials {
    if (isGuest) return 'G';
    final name = userName.trim();
    final parts = name.split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return name.isNotEmpty ? name[0].toUpperCase() : 'U';
  }

  bool get isEmailVerified => _firebaseUser?.emailVerified ?? false;
  String get plan => isGuest ? 'GUEST' : 'PREMIUM PLAN';
  String get memberSince {
    if (isGuest) return '';
    final created = _firebaseUser?.metadata.creationTime;
    if (created == null) return '';
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return 'Since ${months[created.month - 1]} ${created.year}';
  }

  String get cacheSize => '124 MB';
  String get appVersion => '1.2.0 (Stable Build)';

  bool _notificationsOn = true;
  bool get notificationsOn => _notificationsOn;
  void toggleNotifications() {
    _notificationsOn = !_notificationsOn;
    notifyListeners();
  }

  List<StatItem> get stats => const [
    StatItem(value: '12', label: 'TOTAL\nSCANS'),
    StatItem(value: '85', label: 'HEALTH\nSCORE', highlighted: true),
    StatItem(value: '6', label: 'MONTH\nSTREAK'),
  ];

  List<SettingsSection> buildSections(BuildContext context) => [
    SettingsSection(
      label: 'ACCOUNT SETTINGS',
      items: [
        SettingItem(
          icon: Icons.person_outline_rounded,
          title: 'Personal Information',
          subtitle: 'Name, email, phone',
          onTap: () {},
        ),
        SettingItem(
          icon: Icons.credit_card_rounded,
          title: 'Subscription',
          subtitle: 'Manage your current plan',
          onTap: () {},
        ),
      ],
    ),
    SettingsSection(
      label: 'PREFERENCES',
      items: [
        SettingItem(
          icon: Icons.shield_outlined,
          title: 'Privacy & Security',
          subtitle: 'Manage your private data',
          onTap: () {},
        ),
      ],
    ),
    SettingsSection(
      label: 'SUPPORT',
      items: [
        SettingItem(
          icon: Icons.help_outline_rounded,
          title: 'Help Center',
          subtitle: 'FAQs and guides',
          onTap: () {},
        ),
        SettingItem(
          icon: Icons.description_outlined,
          title: 'Terms of Service',
          onTap: () {},
        ),
      ],
    ),
    SettingsSection(
      label: 'CONNECTED APPS',
      items: [
        SettingItem(
          icon: Icons.watch_outlined,
          title: 'Wearable Devices',
          subtitle: 'Sync data from your watch',
          onTap: () {},
        ),
        SettingItem(
          icon: Icons.favorite_outline_rounded,
          title: 'Apple Health / Google Fit',
          subtitle: 'Integrated health metrics',
          iconColor: context.screenColors.red,
          onTap: () {},
        ),
      ],
    ),
    SettingsSection(
      label: 'DATA MANAGEMENT',
      items: [
        SettingItem(
          icon: Icons.file_download_outlined,
          title: 'Export Data (PDF/CSV)',
          onTap: () {},
        ),
        SettingItem(
          icon: Icons.delete_outline_rounded,
          title: 'Clear Cache',
          onTap: () {},
        ),
      ],
    ),
    SettingsSection(
      label: 'ABOUT',
      items: [
        SettingItem(
          icon: Icons.auto_awesome_rounded,
          title: "What's New",
          onTap: () {},
        ),
        SettingItem(
          icon: Icons.policy_outlined,
          title: 'Privacy Policy',
          onTap: () {},
        ),
      ],
    ),
  ];

  Future<void> logout() async => FirebaseAuth.instance.signOut();
}

class ProfileScreen extends BasePage {
  const ProfileScreen({super.key});

  @override
  bool get useBackgroundGradient => false;
  @override
  bool get usePageAnimation => false;
  @override
  bool get useSafeArea => false;
=======
import 'package:finalproject/shared/widgets/backgrounds/background_gradient.dart';
import 'package:finalproject/shared/widgets/buttons/app_bottom_nav.dart';

// Import the controller (adjust path to match your project structure)
import '../controller/Profile_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProfileController(),
      child: const _ProfileBody(),
    );
  }
}

class _ProfileBody extends StatelessWidget {
  const _ProfileBody();

  // ── Dialogs ────────────────────────────────────────────────────────────────
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8

  static void _showLogoutDialog(BuildContext context) {
    final sc = context.screenColors;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.sp(20)),
        ),
        title: Text('Log Out', style: AppTextStyles.instance.titleLarge),
        content: Text(
          'Are you sure you want to log out?',
          style: AppTextStyles.instance.bodyMedium.copyWith(color: sc.muted),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: AppTextStyles.instance.bodyMedium.copyWith(
                color: sc.muted,
              ),
            ),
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
            child: Text(
              'Log Out',
              style: AppTextStyles.instance.bodyMedium.copyWith(
                color: sc.red,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

<<<<<<< HEAD
=======
  static void _showDeleteAccountDialog(BuildContext context) {
    final sc = context.screenColors;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.sp(20)),
        ),
        title: Text('Delete Account', style: AppTextStyles.instance.titleLarge),
        content: Text(
          'This will permanently delete your account and all your data. This action cannot be undone.',
          style: AppTextStyles.instance.bodyMedium.copyWith(color: sc.muted),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: AppTextStyles.instance.bodyMedium.copyWith(
                color: sc.muted,
              ),
            ),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await context.read<ProfileController>().deleteAccount();
              if (context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const SignInPage()),
                  (route) => false,
                );
              }
            },
            child: Text(
              'Delete',
              style: AppTextStyles.instance.bodyMedium.copyWith(
                color: sc.red,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Header ─────────────────────────────────────────────────────────────────

>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
  Widget _buildHeader(BuildContext context, ProfileController ctrl) {
    final cs = Theme.of(context).colorScheme;
    final sc = context.screenColors;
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
          BoxShadow(
            color: cs.primary.withValues(alpha: 0.3),
            blurRadius: context.sp(20),
            offset: Offset(0, context.sp(8)),
          ),
          BoxShadow(
            color: cs.primary.withValues(alpha: 0.12),
            blurRadius: context.sp(6),
            offset: Offset(0, context.sp(2)),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'Profile',
                style: AppTextStyles.instance.headlineSmall.copyWith(
                  color: cs.onPrimary,
                ),
              ),
              const Spacer(),
              Container(
                width: context.sp(38),
                height: context.sp(38),
                decoration: BoxDecoration(
                  color: cs.onPrimary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.settings_rounded,
                  color: cs.onPrimary,
                  size: context.sp(20),
                ),
              ),
            ],
          ),
          SizedBox(height: context.sp(16)),
          Container(
            padding: EdgeInsets.all(context.sp(16)),
            decoration: BoxDecoration(
              color: cs.surface,
              borderRadius: BorderRadius.circular(context.sp(18)),
              boxShadow: Elevation.card(cs.surface, cs.shadow),
            ),
            child: Row(
              children: [
<<<<<<< HEAD
=======
                // ── Avatar ──────────────────────────────────────────────────
                // Shows photo if available, otherwise initials
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
                Container(
                  width: context.sp(60),
                  height: context.sp(60),
                  decoration: BoxDecoration(
                    color: cs.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(context.sp(16)),
                  ),
<<<<<<< HEAD
                  child: Center(
                    child: Text(
                      ctrl.userInitials,
                      style: AppTextStyles.instance.headlineSmall.copyWith(
                        color: cs.primary,
                      ),
                    ),
                  ),
=======
                  clipBehavior: Clip.antiAlias,
                  child: ctrl.photoUrl.isNotEmpty
                      ? Image.network(
                          ctrl.photoUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Center(
                            child: Text(
                              ctrl.userInitials,
                              style: AppTextStyles.instance.headlineSmall
                                  .copyWith(color: cs.primary),
                            ),
                          ),
                        )
                      : Center(
                          child: Text(
                            ctrl.userInitials,
                            style: AppTextStyles.instance.headlineSmall
                                .copyWith(color: cs.primary),
                          ),
                        ),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
                ),
                SizedBox(width: context.sp(12)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
<<<<<<< HEAD
=======
                      // ── Name (from Firestore) ────────────────────────────
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
                      Text(
                        ctrl.userName,
                        style: AppTextStyles.instance.titleLarge.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: context.sp(2)),
<<<<<<< HEAD
=======
                      // ── Email (from Firestore) ───────────────────────────
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
                      Text(
                        ctrl.userEmail,
                        style: AppTextStyles.instance.bodyMedium.copyWith(
                          color: cs.onSurface.withValues(alpha: 0.8),
                        ),
                      ),
                      SizedBox(height: context.sp(6)),
                      Row(
                        children: [
                          Container(
                            width: context.sp(7),
                            height: context.sp(7),
                            decoration: BoxDecoration(
                              color: ctrl.isGuest
                                  ? cs.onSurfaceVariant
                                  : cs.tertiary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: context.sp(5)),
<<<<<<< HEAD
=======
                          // ── Plan badge (from Firestore) ──────────────────
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.sp(8),
                              vertical: context.sp(3),
                            ),
                            decoration: BoxDecoration(
                              color: cs.primaryContainer.withValues(alpha: 0.5),
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Text(
                              ctrl.plan,
                              style: AppTextStyles.instance.labelSmall.copyWith(
                                fontWeight: FontWeight.bold,
                                color: cs.primary,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          if (ctrl.memberSince.isNotEmpty) ...[
                            SizedBox(width: context.sp(6)),
                            Text(
                              ctrl.memberSince,
                              style: AppTextStyles.instance.labelSmall.copyWith(
                                color: sc.muted.withValues(alpha: 0.7),
                              ),
                            ),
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

<<<<<<< HEAD
=======
  // ── Settings icon helper ────────────────────────────────────────────────────

>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
  Widget _settingsIcon(IconData icon, Color color, BuildContext context) {
    return Container(
      width: context.sp(38),
      height: context.sp(38),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(context.sp(10)),
      ),
      child: Icon(icon, size: context.sp(18), color: color),
    );
  }

<<<<<<< HEAD
  @override
  Widget buildBody(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProfileController(),
      child: Builder(
        builder: (context) {
          final ctrl = context.watch<ProfileController>();
          final sc = context.screenColors;
          final cs = Theme.of(context).colorScheme;
          final shadow = Elevation.card(cs.surface, cs.shadow);

          return BackgroundGradient(
            useSafeArea: false,
            child: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  context.sp(16),
                  0,
                  context.sp(16),
                  context.sp(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(context, ctrl),
                    SizedBox(height: context.sp(16)),

                    if (ctrl.isGuest) ...[
                      Container(
                        padding: EdgeInsets.all(context.sp(20)),
                        decoration: BoxDecoration(
                          color: sc.surface,
                          borderRadius: BorderRadius.circular(context.sp(20)),
                          border: Border.all(color: sc.border),
                          boxShadow: shadow,
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.lock_outline_rounded,
                              size: context.sp(40),
                              color: cs.primary,
                            ),
                            SizedBox(height: context.sp(12)),
                            Text(
                              "You're browsing as a Guest",
                              style: AppTextStyles.instance.titleLarge.copyWith(
                                color: sc.muted,
                              ),
                            ),
                            SizedBox(height: context.sp(6)),
                            Text(
                              "Sign in to access your full profile,\nhealth history and personalized plan.",
                              textAlign: TextAlign.center,
                              style: AppTextStyles.instance.bodySmall.copyWith(
                                color: sc.muted,
                              ),
                            ),
                            SizedBox(height: context.sp(16)),
                            PrimaryButton(
                              text: 'Sign In / Create Account',
                              onPressed: () => Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const SignInPage(),
                                ),
                                (route) => false,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: context.sp(16)),
                    ],

                    if (!ctrl.isGuest) ...[
                      Container(
                        padding: EdgeInsets.symmetric(vertical: context.sp(14)),
                        decoration: BoxDecoration(
                          color: sc.surface,
                          borderRadius: BorderRadius.circular(context.sp(20)),
                          border: Border.all(color: sc.border),
                          boxShadow: shadow,
                        ),
                        child: Row(
                          children: () {
                            final items = <Widget>[];
                            for (final stat in ctrl.stats) {
                              final isLast = stat == ctrl.stats.last;
                              final hl = stat.highlighted;
                              items.add(
                                Expanded(
                                  child: Container(
                                    padding: hl
                                        ? EdgeInsets.symmetric(
                                            vertical: context.sp(8),
                                          )
                                        : EdgeInsets.zero,
                                    decoration: hl
                                        ? BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [cs.primary, cs.secondary],
                                              begin: Alignment.topLeft,
                                              end: Alignment.bottomRight,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              context.sp(14),
                                            ),
                                          )
                                        : null,
                                    child: Column(
                                      children: [
                                        Text(
                                          stat.value,
                                          style: AppTextStyles.instance.displaySmall
                                              .copyWith(
                                                fontSize: context.sp(26),
                                                fontWeight: FontWeight.bold,
                                                color: hl ? Colors.white : sc.dark,
                                              ),
                                        ),
                                        SizedBox(height: context.sp(2)),
                                        Text(
                                          stat.label,
                                          textAlign: TextAlign.center,
                                          style: AppTextStyles.instance.labelSmall
                                              .copyWith(
                                                fontWeight: FontWeight.w600,
                                                color: hl
                                                    ? Colors.white.withValues(
                                                        alpha: 0.85,
                                                      )
                                                    : sc.muted,
                                                letterSpacing: 0.4,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                              if (!isLast) {
                                items.add(
                                  Container(
                                    width: 1,
                                    height: context.sp(40),
                                    color: sc.border,
                                  ),
                                );
                              }
                            }
                            return items;
                          }(),
                        ),
                      ),
                      SizedBox(height: context.sp(14)),
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          padding: EdgeInsets.all(context.sp(16)),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                cs.primary.withValues(alpha: 0.8),
                                cs.primary,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(context.sp(18)),
                            boxShadow: [
                              BoxShadow(
                                color: cs.primary.withValues(alpha: 0.3),
                                blurRadius: context.sp(16),
                                offset: Offset(0, context.sp(6)),
                              ),
                              BoxShadow(
                                color: cs.primary.withValues(alpha: 0.12),
                                blurRadius: context.sp(6),
                                offset: Offset(0, context.sp(2)),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: context.sp(42),
                                height: context.sp(42),
                                decoration: BoxDecoration(
                                  color: cs.onPrimary.withValues(alpha: 0.12),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.bolt_rounded,
                                  color: cs.onPrimary,
                                  size: context.sp(24),
                                ),
                              ),
                              SizedBox(width: context.sp(12)),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Health Summary Report',
                                      style: AppTextStyles.instance.titleMedium
                                          .copyWith(
                                            color: cs.onPrimary,
                                            fontWeight: FontWeight.bold,
=======
  // ── Build ───────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<ProfileController>();
    final sc = context.screenColors;
    final cs = Theme.of(context).colorScheme;
    final shadow = Elevation.card(cs.surface, cs.shadow);

    // Show a full-screen loader while Firestore data is being fetched
    if (ctrl.isLoading) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: BackgroundGradient(
          useSafeArea: false,
          child: const Center(child: CircularProgressIndicator()),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BackgroundGradient(
        useSafeArea: false,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              context.sp(16),
              0,
              context.sp(16),
              context.sp(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Profile header ───────────────────────────────────────────
                _buildHeader(context, ctrl),
                SizedBox(height: context.sp(16)),

                // ── Guest banner ─────────────────────────────────────────────
                if (ctrl.isGuest) ...[
                  Container(
                    padding: EdgeInsets.all(context.sp(20)),
                    decoration: BoxDecoration(
                      color: sc.surface,
                      borderRadius: BorderRadius.circular(context.sp(20)),
                      border: Border.all(color: sc.border),
                      boxShadow: shadow,
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.lock_outline_rounded,
                          size: context.sp(40),
                          color: cs.primary,
                        ),
                        SizedBox(height: context.sp(12)),
                        Text(
                          "You're browsing as a Guest",
                          style: AppTextStyles.instance.titleLarge.copyWith(
                            color: sc.muted,
                          ),
                        ),
                        SizedBox(height: context.sp(6)),
                        Text(
                          "Sign in to access your full profile,\nhealth history and personalized plan.",
                          textAlign: TextAlign.center,
                          style: AppTextStyles.instance.bodySmall.copyWith(
                            color: sc.muted,
                          ),
                        ),
                        SizedBox(height: context.sp(16)),
                        PrimaryButton(
                          text: 'Sign In / Create Account',
                          onPressed: () => Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SignInPage(),
                            ),
                            (route) => false,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: context.sp(16)),
                ],

                // ── Stats row (only for signed-in users) ─────────────────────
                if (!ctrl.isGuest) ...[
                  Container(
                    padding: EdgeInsets.symmetric(vertical: context.sp(14)),
                    decoration: BoxDecoration(
                      color: sc.surface,
                      borderRadius: BorderRadius.circular(context.sp(20)),
                      border: Border.all(color: sc.border),
                      boxShadow: shadow,
                    ),
                    child: Row(
                      children: () {
                        final items = <Widget>[];
                        for (final stat in ctrl.stats) {
                          final isLast = stat == ctrl.stats.last;
                          final hl = stat.highlighted;
                          items.add(
                            Expanded(
                              child: Container(
                                padding: hl
                                    ? EdgeInsets.symmetric(
                                        vertical: context.sp(8),
                                      )
                                    : EdgeInsets.zero,
                                decoration: hl
                                    ? BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [cs.primary, cs.secondary],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          context.sp(14),
                                        ),
                                      )
                                    : null,
                                child: Column(
                                  children: [
                                    Text(
                                      stat.value,
                                      style: AppTextStyles.instance.displaySmall
                                          .copyWith(
                                            fontSize: context.sp(26),
                                            fontWeight: FontWeight.bold,
                                            color: hl ? Colors.white : sc.dark,
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
                                          ),
                                    ),
                                    SizedBox(height: context.sp(2)),
                                    Text(
<<<<<<< HEAD
                                      'Detailed spine health history',
                                      style: AppTextStyles.instance.bodySmall
                                          .copyWith(
                                            color: cs.onPrimary.withValues(
                                              alpha: 0.8,
                                            ),
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.chevron_right_rounded,
                                color: cs.onPrimary,
                                size: context.sp(22),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: context.sp(20)),
                    ],

                    ...ctrl.buildSections(context).asMap().entries.map((entry) {
                      final section = entry.value;
                      final isAccount = section.label == 'ACCOUNT SETTINGS';
                      final isPrefs = section.label == 'PREFERENCES';
                      return Padding(
                        padding: EdgeInsets.only(bottom: context.sp(20)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(
                                left: context.sp(4),
                                bottom: context.sp(8),
                              ),
                              child: Text(
                                section.label,
                                style: AppTextStyles.instance.labelSmall.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: sc.muted,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ),
                            Card(
                              margin: EdgeInsets.zero,
                              child: Column(
                                children: [
                                  if (isAccount) ...[
                                    ListTile(
                                      leading: _settingsIcon(
                                        section.items[0].icon,
                                        section.items[0].iconColor ?? cs.primary,
                                        context,
                                      ),
                                      title: Text(
                                        section.items[0].title,
                                        style: AppTextStyles.instance.titleMedium,
                                      ),
                                      subtitle: section.items[0].subtitle != null
                                          ? Text(
                                              section.items[0].subtitle!,
                                              style: AppTextStyles
                                                  .instance
                                                  .bodySmall
                                                  .copyWith(color: sc.muted),
                                            )
                                          : null,
                                      trailing: Icon(
                                        Icons.chevron_right_rounded,
                                        size: context.sp(18),
                                        color: sc.muted,
                                      ),
                                      onTap: section.items[0].onTap,
                                    ),
                                    const Divider(),
                                    ListTile(
                                      leading: _settingsIcon(
                                        section.items[1].icon,
                                        section.items[1].iconColor ?? cs.primary,
                                        context,
                                      ),
                                      title: Text(
                                        section.items[1].title,
                                        style: AppTextStyles.instance.titleMedium,
                                      ),
                                      subtitle: section.items[1].subtitle != null
                                          ? Text(
                                              section.items[1].subtitle!,
                                              style: AppTextStyles
                                                  .instance
                                                  .bodySmall
                                                  .copyWith(color: sc.muted),
                                            )
                                          : null,
                                      trailing: Icon(
                                        Icons.chevron_right_rounded,
                                        size: context.sp(18),
                                        color: sc.muted,
                                      ),
                                      onTap: section.items[1].onTap,
                                    ),
                                    const Divider(),
                                    SwitchListTile(
                                      secondary: _settingsIcon(
                                        Icons.notifications_none_rounded,
                                        cs.primary,
                                        context,
                                      ),
                                      title: Text(
                                        'Notifications',
                                        style: AppTextStyles.instance.titleMedium,
                                      ),
                                      value: ctrl.notificationsOn,
                                      onChanged: (_) => ctrl.toggleNotifications(),
                                    ),
                                  ] else if (isPrefs) ...[
                                    const _DarkModeTile(),
                                    const Divider(),
                                    ListTile(
                                      leading: _settingsIcon(
                                        section.items[0].icon,
                                        section.items[0].iconColor ?? cs.primary,
                                        context,
                                      ),
                                      title: Text(
                                        section.items[0].title,
                                        style: AppTextStyles.instance.titleMedium,
                                      ),
                                      subtitle: section.items[0].subtitle != null
                                          ? Text(
                                              section.items[0].subtitle!,
                                              style: AppTextStyles
                                                  .instance
                                                  .bodySmall
                                                  .copyWith(color: sc.muted),
                                            )
                                          : null,
                                      trailing: Icon(
                                        Icons.chevron_right_rounded,
                                        size: context.sp(18),
                                        color: sc.muted,
                                      ),
                                      onTap: section.items[0].onTap,
                                    ),
                                  ] else ...[
                                    ...section.items.asMap().entries.map((e) {
                                      final i = e.value;
                                      final isLast =
                                          e.key == section.items.length - 1;
                                      return Column(
                                        children: [
                                          ListTile(
                                            leading: _settingsIcon(
                                              i.icon,
                                              i.iconColor ?? cs.primary,
                                              context,
                                            ),
                                            title: Text(
                                              i.title,
                                              style: AppTextStyles
                                                  .instance
                                                  .titleMedium,
                                            ),
                                            subtitle: i.subtitle != null
                                                ? Text(
                                                    i.subtitle!,
                                                    style: AppTextStyles
                                                        .instance
                                                        .bodySmall
                                                        .copyWith(color: sc.muted),
                                                  )
                                                : null,
                                            trailing: Icon(
                                              Icons.chevron_right_rounded,
                                              size: context.sp(18),
                                              color: sc.muted,
                                            ),
                                            onTap: i.onTap,
                                          ),
                                          if (!isLast) const Divider(),
                                        ],
                                      );
                                    }),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }),

                    if (!ctrl.isGuest) ...[
                      GestureDetector(
                        onTap: () => _showLogoutDialog(context),
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.logout_rounded,
                                color: sc.red,
                                size: context.sp(18),
                              ),
                              SizedBox(width: context.sp(6)),
                              Text(
                                'Log Out',
                                style: AppTextStyles.instance.titleLarge.copyWith(
                                  color: sc.red,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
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
                              Icon(
                                Icons.delete_forever_rounded,
                                color: sc.muted,
                                size: context.sp(14),
                              ),
                              SizedBox(width: context.sp(4)),
                              Text(
                                'Delete Account',
                                style: AppTextStyles.instance.bodySmall.copyWith(
                                  color: sc.muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                    SizedBox(height: context.sp(12)),
                    Center(
                      child: Text(
                        'SPINE SCIENCE',
                        style: AppTextStyles.instance.labelSmall.copyWith(
                          color: sc.muted.withValues(alpha: 0.6),
                          letterSpacing: 2,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(height: context.sp(16)),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _DarkModeTile extends StatelessWidget {
  const _DarkModeTile();

  @override
  Widget build(BuildContext context) {
    final themeCtrl = context.watch<ThemeController>();
    final cs = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GestureDetector(
        onTapUp: (details) async {
          final box = context.findRenderObject() as RenderBox;
          final origin = box.localToGlobal(details.localPosition);

          await ThemeRippleSwitcher.of(context).animateThemeChange(
            origin,
            () => themeCtrl.toggleTheme(),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: cs.surface,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: cs.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  themeCtrl.isDark
                      ? Icons.dark_mode_rounded
                      : Icons.light_mode_rounded,
                  color: cs.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  'Dark Mode',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: cs.onSurface,
                  ),
                ),
              ),
              Switch.adaptive(
                value: themeCtrl.isDark,
                onChanged: (_) => themeCtrl.toggleTheme(),
                activeThumbColor: cs.primary,
              ),
            ],
=======
                                      stat.label,
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.instance.labelSmall
                                          .copyWith(
                                            fontWeight: FontWeight.w600,
                                            color: hl
                                                ? Colors.white.withValues(
                                                    alpha: 0.85,
                                                  )
                                                : sc.muted,
                                            letterSpacing: 0.4,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                          if (!isLast) {
                            items.add(
                              Container(
                                width: 1,
                                height: context.sp(40),
                                color: sc.border,
                              ),
                            );
                          }
                        }
                        return items;
                      }(),
                    ),
                  ),
                  SizedBox(height: context.sp(14)),

                  // ── Health Summary banner ──────────────────────────────────
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: EdgeInsets.all(context.sp(16)),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            cs.primary.withValues(alpha: 0.8),
                            cs.primary,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(context.sp(18)),
                        boxShadow: [
                          BoxShadow(
                            color: cs.primary.withValues(alpha: 0.3),
                            blurRadius: context.sp(16),
                            offset: Offset(0, context.sp(6)),
                          ),
                          BoxShadow(
                            color: cs.primary.withValues(alpha: 0.12),
                            blurRadius: context.sp(6),
                            offset: Offset(0, context.sp(2)),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: context.sp(42),
                            height: context.sp(42),
                            decoration: BoxDecoration(
                              color: cs.onPrimary.withValues(alpha: 0.12),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.bolt_rounded,
                              color: cs.onPrimary,
                              size: context.sp(24),
                            ),
                          ),
                          SizedBox(width: context.sp(12)),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Health Summary Report',
                                  style: AppTextStyles.instance.titleMedium
                                      .copyWith(
                                        color: cs.onPrimary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                                SizedBox(height: context.sp(2)),
                                Text(
                                  'Detailed spine health history',
                                  style: AppTextStyles.instance.bodySmall
                                      .copyWith(
                                        color: cs.onPrimary.withValues(
                                          alpha: 0.8,
                                        ),
                                      ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.chevron_right_rounded,
                            color: cs.onPrimary,
                            size: context.sp(22),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: context.sp(20)),
                ],

                // ── Settings sections ─────────────────────────────────────────
                ...ctrl.buildSections(context).asMap().entries.map((entry) {
                  final section = entry.value;
                  final isAccount = section.label == 'ACCOUNT SETTINGS';
                  final isPrefs = section.label == 'PREFERENCES';
                  return Padding(
                    padding: EdgeInsets.only(bottom: context.sp(20)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                            left: context.sp(4),
                            bottom: context.sp(8),
                          ),
                          child: Text(
                            section.label,
                            style: AppTextStyles.instance.labelSmall.copyWith(
                              fontWeight: FontWeight.w700,
                              color: sc.muted,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                        Card(
                          margin: EdgeInsets.zero,
                          child: Column(
                            children: [
                              if (isAccount) ...[
                                ListTile(
                                  leading: _settingsIcon(
                                    section.items[0].icon,
                                    section.items[0].iconColor ?? cs.primary,
                                    context,
                                  ),
                                  title: Text(
                                    section.items[0].title,
                                    style: AppTextStyles.instance.titleMedium,
                                  ),
                                  subtitle: section.items[0].subtitle != null
                                      ? Text(
                                          section.items[0].subtitle!,
                                          style: AppTextStyles
                                              .instance
                                              .bodySmall
                                              .copyWith(color: sc.muted),
                                        )
                                      : null,
                                  trailing: Icon(
                                    Icons.chevron_right_rounded,
                                    size: context.sp(18),
                                    color: sc.muted,
                                  ),
                                  onTap: section.items[0].onTap,
                                ),
                                const Divider(),
                                ListTile(
                                  leading: _settingsIcon(
                                    section.items[1].icon,
                                    section.items[1].iconColor ?? cs.primary,
                                    context,
                                  ),
                                  title: Text(
                                    section.items[1].title,
                                    style: AppTextStyles.instance.titleMedium,
                                  ),
                                  subtitle: section.items[1].subtitle != null
                                      ? Text(
                                          section.items[1].subtitle!,
                                          style: AppTextStyles
                                              .instance
                                              .bodySmall
                                              .copyWith(color: sc.muted),
                                        )
                                      : null,
                                  trailing: Icon(
                                    Icons.chevron_right_rounded,
                                    size: context.sp(18),
                                    color: sc.muted,
                                  ),
                                  onTap: section.items[1].onTap,
                                ),
                                const Divider(),
                                SwitchListTile(
                                  secondary: _settingsIcon(
                                    Icons.notifications_none_rounded,
                                    cs.primary,
                                    context,
                                  ),
                                  title: Text(
                                    'Notifications',
                                    style: AppTextStyles.instance.titleMedium,
                                  ),
                                  value: ctrl.notificationsOn,
                                  onChanged: (_) => ctrl.toggleNotifications(),
                                ),
                              ] else if (isPrefs) ...[
                                SwitchListTile(
                                  secondary: _settingsIcon(
                                    Icons.dark_mode_outlined,
                                    cs.primary,
                                    context,
                                  ),
                                  title: Text(
                                    'Dark Mode',
                                    style: AppTextStyles.instance.titleMedium,
                                  ),
                                  value: ThemeController.isDark,
                                  onChanged: (_) => ThemeController.toggle(),
                                ),
                                const Divider(),
                                ListTile(
                                  leading: _settingsIcon(
                                    section.items[0].icon,
                                    section.items[0].iconColor ?? cs.primary,
                                    context,
                                  ),
                                  title: Text(
                                    section.items[0].title,
                                    style: AppTextStyles.instance.titleMedium,
                                  ),
                                  subtitle: section.items[0].subtitle != null
                                      ? Text(
                                          section.items[0].subtitle!,
                                          style: AppTextStyles
                                              .instance
                                              .bodySmall
                                              .copyWith(color: sc.muted),
                                        )
                                      : null,
                                  trailing: Icon(
                                    Icons.chevron_right_rounded,
                                    size: context.sp(18),
                                    color: sc.muted,
                                  ),
                                  onTap: section.items[0].onTap,
                                ),
                              ] else ...[
                                ...section.items.asMap().entries.map((e) {
                                  final i = e.value;
                                  final isLast =
                                      e.key == section.items.length - 1;
                                  return Column(
                                    children: [
                                      ListTile(
                                        leading: _settingsIcon(
                                          i.icon,
                                          i.iconColor ?? cs.primary,
                                          context,
                                        ),
                                        title: Text(
                                          i.title,
                                          style: AppTextStyles
                                              .instance
                                              .titleMedium,
                                        ),
                                        subtitle: i.subtitle != null
                                            ? Text(
                                                i.subtitle!,
                                                style: AppTextStyles
                                                    .instance
                                                    .bodySmall
                                                    .copyWith(color: sc.muted),
                                              )
                                            : null,
                                        trailing: Icon(
                                          Icons.chevron_right_rounded,
                                          size: context.sp(18),
                                          color: sc.muted,
                                        ),
                                        onTap: i.onTap,
                                      ),
                                      if (!isLast) const Divider(),
                                    ],
                                  );
                                }),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                // ── Logout / Delete account ───────────────────────────────────
                if (!ctrl.isGuest) ...[
                  GestureDetector(
                    onTap: () => _showLogoutDialog(context),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.logout_rounded,
                            color: sc.red,
                            size: context.sp(18),
                          ),
                          SizedBox(width: context.sp(6)),
                          Text(
                            'Log Out',
                            style: AppTextStyles.instance.titleLarge.copyWith(
                              color: sc.red,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: context.sp(12)),
                  GestureDetector(
                    // ✅ Connected to deleteAccount() in the controller
                    onTap: () => _showDeleteAccountDialog(context),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.delete_forever_rounded,
                            color: sc.muted,
                            size: context.sp(14),
                          ),
                          SizedBox(width: context.sp(4)),
                          Text(
                            'Delete Account',
                            style: AppTextStyles.instance.bodySmall.copyWith(
                              color: sc.muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],

                SizedBox(height: context.sp(12)),
                Center(
                  child: Text(
                    'SPINE SCIENCE',
                    style: AppTextStyles.instance.labelSmall.copyWith(
                      color: sc.muted.withValues(alpha: 0.6),
                      letterSpacing: 2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: context.sp(16)),
              ],
            ),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
          ),
        ),
      ),
    );
  }
<<<<<<< HEAD
}
=======
}
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
