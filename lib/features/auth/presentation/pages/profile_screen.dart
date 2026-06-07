import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:finalproject/features/auth/presentation/pages/login_page/login_page.dart';
import 'package:finalproject/core/theme/size_config.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/core/theme/theme_controller.dart';
import 'package:finalproject/core/theme/theme_ripple_switcher.dart';
import 'package:finalproject/shared/widgets/backgrounds/background_gradient.dart';
import 'package:finalproject/shared/widgets/buttons/app_bottom_nav.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/shared/widgets/pages/base_page.dart';

// ─────────────────────────────────────────────────────────────────────────────
//  Model classes
// ─────────────────────────────────────────────────────────────────────────────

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

// ─────────────────────────────────────────────────────────────────────────────
//  Controller  –  يجلب كل البيانات من Firestore
// ─────────────────────────────────────────────────────────────────────────────

class ProfileController extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ── حالة التحميل ────────────────────────────────────────────────────────────
  bool _isLoading = true;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  // ── بيانات المستخدم من Firestore ────────────────────────────────────────────
  String _displayName = '';
  String _username    = '';
  String _email       = '';
  String _photoUrl    = '';
  String _plan        = 'FREE';
  int    _totalScans  = 0;
  int    _healthScore = 0;
  int    _monthStreak = 0;
  bool   _notificationsOn = true;
  String _appVersion  = '';
  String _cacheSize   = '— MB';

  // ── Getters ─────────────────────────────────────────────────────────────────
  User? get _firebaseUser => _auth.currentUser;

  bool get isGuest => _firebaseUser == null || _firebaseUser!.isAnonymous;

  /// الأولوية: displayName ← username ← Auth displayName ← email prefix
  String get userName {
    if (isGuest) return 'Guest User';
    if (_displayName.isNotEmpty) return _displayName;
    if (_username.isNotEmpty)    return _username;
    if (_firebaseUser?.displayName?.isNotEmpty == true) {
      return _firebaseUser!.displayName!;
    }
    return _firebaseUser?.email?.split('@').first ?? 'User';
  }

  String get userEmail => isGuest
      ? 'Not signed in'
      : (_email.isNotEmpty ? _email : _firebaseUser?.email ?? '');

  String get photoUrl => _photoUrl;

  String get userInitials {
    if (isGuest) return 'G';
    final name  = userName.trim();
    final parts = name.split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return name.isNotEmpty ? name[0].toUpperCase() : 'U';
  }

  bool   get isEmailVerified => _firebaseUser?.emailVerified ?? false;
  String get plan            => isGuest ? 'GUEST' : _plan;
  String get cacheSize       => _cacheSize;
  String get appVersion      => _appVersion;
  bool   get notificationsOn => _notificationsOn;

  String get memberSince {
    if (isGuest) return '';
    final created = _firebaseUser?.metadata.creationTime;
    if (created == null) return '';
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return 'Since ${months[created.month - 1]} ${created.year}';
  }

  List<StatItem> get stats => [
    StatItem(value: _totalScans.toString(),  label: 'TOTAL\nSCANS'),
    StatItem(value: _healthScore.toString(), label: 'HEALTH\nSCORE', highlighted: true),
    StatItem(value: _monthStreak.toString(), label: 'MONTH\nSTREAK'),
  ];

  // ── البناء ──────────────────────────────────────────────────────────────────
  ProfileController() {
    _init();
  }

  Future<void> _init() async {
    _isLoading = true;
    _error     = null;
    notifyListeners();

    try {
      await Future.wait([
        _loadUserProfile(),
        _loadUserStats(),
        _loadAppVersion(),
        _loadCacheSize(),
      ]);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// users/{uid}
  /// الحقول المتوقعة: username, email, displayName, photoUrl, plan, notificationsOn
  Future<void> _loadUserProfile() async {
    if (isGuest) return;
    final doc = await _firestore.collection('users').doc(_firebaseUser!.uid).get();
    if (doc.exists) {
      final d = doc.data()!;
      _displayName     = (d['displayName']     as String? ?? '').trim();
      _username        = (d['username']         as String? ?? '').trim();
      _email           = (d['email']            as String? ?? '').trim();
      _photoUrl        = (d['photoUrl']         as String? ?? '').trim();
      _plan            = (d['plan']             as String? ?? 'FREE').toUpperCase();
      _notificationsOn =  d['notificationsOn']  as bool?   ?? true;
    } else {
      _displayName = _firebaseUser?.displayName ?? '';
      _email       = _firebaseUser?.email       ?? '';
      _photoUrl    = _firebaseUser?.photoURL    ?? '';
    }
  }

  /// users/{uid}/stats/summary
  /// الحقول المتوقعة: totalScans, healthScore, monthStreak
  Future<void> _loadUserStats() async {
    if (isGuest) return;
    final doc = await _firestore
        .collection('users')
        .doc(_firebaseUser!.uid)
        .collection('stats')
        .doc('summary')
        .get();
    if (doc.exists) {
      final d = doc.data()!;
      _totalScans  = (d['totalScans']  as num? ?? 0).toInt();
      _healthScore = (d['healthScore'] as num? ?? 0).toInt();
      _monthStreak = (d['monthStreak'] as num? ?? 0).toInt();
    }
  }

  Future<void> _loadAppVersion() async {
    try {
      final info  = await PackageInfo.fromPlatform();
      _appVersion = '${info.version} (Build ${info.buildNumber})';
    } catch (_) {
      _appVersion = 'Unknown';
    }
  }

  Future<void> _loadCacheSize() async {
    // TODO: استبدل بحساب حقيقي عبر path_provider إن أردتِ
    _cacheSize = '— MB';
  }

  // ── الأوامر العامة ───────────────────────────────────────────────────────────
  Future<void> refresh() => _init();

  Future<void> toggleNotifications() async {
    _notificationsOn = !_notificationsOn;
    notifyListeners();
    if (!isGuest) {
      await _firestore
          .collection('users')
          .doc(_firebaseUser!.uid)
          .update({'notificationsOn': _notificationsOn});
    }
  }

  Future<void> clearCache() async {
    _cacheSize = '0 MB';
    notifyListeners();
  }

  Future<void> logout() async => _auth.signOut();

  Future<void> deleteAccount() async {
    if (isGuest) return;
    final uid = _firebaseUser!.uid;
    await _firestore.collection('users').doc(uid).delete();
    await _firebaseUser!.delete();
  }

  // ── أقسام الإعدادات ──────────────────────────────────────────────────────────
  List<SettingsSection> buildSections(BuildContext context) {
    return [
      SettingsSection(
        label: 'ACCOUNT SETTINGS',
        items: [
          SettingItem(icon: Icons.person_outline_rounded,  title: 'Personal Information', subtitle: 'Name, email, phone',        onTap: () {}),
          SettingItem(icon: Icons.credit_card_rounded,     title: 'Subscription',         subtitle: 'Manage your current plan',  onTap: () {}),
        ],
      ),
      SettingsSection(
        label: 'PREFERENCES',
        items: [
          SettingItem(icon: Icons.shield_outlined, title: 'Privacy & Security', subtitle: 'Manage your private data', onTap: () {}),
        ],
      ),
      SettingsSection(
        label: 'SUPPORT',
        items: [
          SettingItem(icon: Icons.help_outline_rounded,  title: 'Help Center',     subtitle: 'FAQs and guides', onTap: () {}),
          SettingItem(icon: Icons.description_outlined,  title: 'Terms of Service',                             onTap: () {}),
        ],
      ),
      SettingsSection(
        label: 'CONNECTED APPS',
        items: [
          SettingItem(icon: Icons.watch_outlined,           title: 'Wearable Devices',           subtitle: 'Sync data from your watch',    onTap: () {}),
          SettingItem(icon: Icons.favorite_outline_rounded, title: 'Apple Health / Google Fit',  subtitle: 'Integrated health metrics',
              iconColor: Theme.of(context).colorScheme.error, onTap: () {}),
        ],
      ),
      SettingsSection(
        label: 'DATA MANAGEMENT',
        items: [
          SettingItem(icon: Icons.file_download_outlined,  title: 'Export Data (PDF/CSV)',  onTap: () {}),
          SettingItem(icon: Icons.delete_outline_rounded,  title: 'Clear Cache', subtitle: cacheSize, onTap: clearCache),
        ],
      ),
      SettingsSection(
        label: 'ABOUT',
        items: [
          SettingItem(icon: Icons.auto_awesome_rounded, title: "What's New",     onTap: () {}),
          SettingItem(icon: Icons.policy_outlined,      title: 'Privacy Policy', onTap: () {}),
        ],
      ),
    ];
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  ProfileScreen  –  يرث BasePage تماماً كما كان
// ─────────────────────────────────────────────────────────────────────────────

class ProfileScreen extends BasePage {
  const ProfileScreen({super.key});

  @override
  bool get useBackgroundGradient => false;
  @override
  bool get usePageAnimation => false;
  @override
  bool get useSafeArea => false;

  @override
  Widget buildBody(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProfileController(),
      child: const _ProfileBody(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  _ProfileBody
// ─────────────────────────────────────────────────────────────────────────────

class _ProfileBody extends StatelessWidget {
  const _ProfileBody();

  // ── Dialogs ──────────────────────────────────────────────────────────────────

  static void _showLogoutDialog(BuildContext context) {
    final sc = context.screenColors;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(context.sp(20))),
        title:   Text('Log Out', style: AppTextStyles.instance.titleLarge),
        content: Text('Are you sure you want to log out?',
            style: AppTextStyles.instance.bodyMedium.copyWith(color: sc.muted)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: AppTextStyles.instance.bodyMedium.copyWith(color: sc.muted)),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await context.read<ProfileController>().logout();
              if (context.mounted) {
                Navigator.pushAndRemoveUntil(context,
                    MaterialPageRoute(builder: (_) =>  SignInPage()),
                    (route) => false);
              }
            },
            child: Text('Log Out',
                style: AppTextStyles.instance.bodyMedium
                    .copyWith(color: sc.red, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  static void _showDeleteAccountDialog(BuildContext context) {
    final sc = context.screenColors;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(context.sp(20))),
        title:   Text('Delete Account', style: AppTextStyles.instance.titleLarge),
        content: Text(
            'This will permanently delete your account and all your data. This action cannot be undone.',
            style: AppTextStyles.instance.bodyMedium.copyWith(color: sc.muted)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel',
                style: AppTextStyles.instance.bodyMedium.copyWith(color: sc.muted)),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await context.read<ProfileController>().deleteAccount();
              if (context.mounted) {
                Navigator.pushAndRemoveUntil(context,
                    MaterialPageRoute(builder: (_) =>  SignInPage()),
                    (route) => false);
              }
            },
            child: Text('Delete',
                style: AppTextStyles.instance.bodyMedium
                    .copyWith(color: sc.red, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  // ── Header ───────────────────────────────────────────────────────────────────

  Widget _buildHeader(BuildContext context, ProfileController ctrl) {
    final cs = Theme.of(context).colorScheme;
    final sc = context.screenColors;

    return Container(
      padding: EdgeInsets.all(context.sp(16)),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [cs.primary.withValues(alpha: 0.8), cs.primary.withValues(alpha: 0.4)],
          begin: Alignment.topLeft,
          end:   Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(context.sp(12)),
        boxShadow: [
          BoxShadow(color: cs.primary.withValues(alpha: 0.3),  blurRadius: context.sp(20), offset: Offset(0, context.sp(8))),
          BoxShadow(color: cs.primary.withValues(alpha: 0.12), blurRadius: context.sp(6),  offset: Offset(0, context.sp(2))),
        ],
      ),
      child: Column(
        children: [
          // عنوان + أيقونة الإعدادات
          Row(
            children: [
              Text('Profile',
                  style: AppTextStyles.instance.headlineSmall.copyWith(color: cs.onPrimary)),
              const Spacer(),
              Container(
                width: context.sp(38), height: context.sp(38),
                decoration: BoxDecoration(
                    color: cs.onPrimary.withValues(alpha: 0.12), shape: BoxShape.circle),
                child: Icon(Icons.settings_rounded, color: cs.onPrimary, size: context.sp(20)),
              ),
            ],
          ),
          SizedBox(height: context.sp(16)),

          // بطاقة بيانات المستخدم
          Container(
            padding: EdgeInsets.all(context.sp(16)),
            decoration: BoxDecoration(
              color: cs.surface,
              borderRadius: BorderRadius.circular(context.sp(18)),
              boxShadow: Elevation.card(cs.surface, cs.shadow),
            ),
            child: Row(
              children: [
                // Avatar
                Container(
                  width: context.sp(60), height: context.sp(60),
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: cs.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(context.sp(16)),
                  ),
                  child: ctrl.photoUrl.isNotEmpty
                      ? Image.network(
                          ctrl.photoUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Center(
                            child: Text(ctrl.userInitials,
                                style: AppTextStyles.instance.headlineSmall
                                    .copyWith(color: cs.primary)),
                          ),
                        )
                      : Center(
                          child: Text(ctrl.userInitials,
                              style: AppTextStyles.instance.headlineSmall
                                  .copyWith(color: cs.primary)),
                        ),
                ),
                SizedBox(width: context.sp(12)),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // الاسم – من Firestore (username أو displayName)
                      Text(ctrl.userName,
                          style: AppTextStyles.instance.titleLarge
                              .copyWith(fontWeight: FontWeight.bold)),
                      SizedBox(height: context.sp(2)),
                      // الإيميل – من Firestore
                      Text(ctrl.userEmail,
                          style: AppTextStyles.instance.bodyMedium
                              .copyWith(color: cs.onSurface.withValues(alpha: 0.8))),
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
                          // بادج الخطة – من Firestore
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: context.sp(8), vertical: context.sp(3)),
                            decoration: BoxDecoration(
                              color: cs.primaryContainer.withValues(alpha: 0.5),
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Text(ctrl.plan,
                                style: AppTextStyles.instance.labelSmall.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: cs.primary,
                                    letterSpacing: 0.5)),
                          ),
                          if (ctrl.memberSince.isNotEmpty) ...[
                            SizedBox(width: context.sp(6)),
                            Text(ctrl.memberSince,
                                style: AppTextStyles.instance.labelSmall
                                    .copyWith(color: sc.muted.withValues(alpha: 0.7))),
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

  // ── أيقونة الإعداد ────────────────────────────────────────────────────────────

  Widget _settingsIcon(IconData icon, Color color, BuildContext context) {
    return Container(
      width: context.sp(38), height: context.sp(38),
      decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(context.sp(10))),
      child: Icon(icon, size: context.sp(18), color: color),
    );
  }

  // ── Build ─────────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final ctrl   = context.watch<ProfileController>();
    final sc     = context.screenColors;
    final cs     = Theme.of(context).colorScheme;
    final shadow = Elevation.card(cs.surface, cs.shadow);

    // شاشة تحميل ريثما تُجلب البيانات من Firestore
    if (ctrl.isLoading) {
      return BackgroundGradient(
        useSafeArea: false,
        child: const SafeArea(
          child: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    return BackgroundGradient(
      useSafeArea: false,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
              context.sp(16), 0, context.sp(16), context.sp(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ── هيدر الملف الشخصي ─────────────────────────────────────────
              _buildHeader(context, ctrl),
              SizedBox(height: context.sp(16)),

              // ── بانر الضيف ────────────────────────────────────────────────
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
                      Icon(Icons.lock_outline_rounded, size: context.sp(40), color: cs.primary),
                      SizedBox(height: context.sp(12)),
                      Text("You're browsing as a Guest",
                          style: AppTextStyles.instance.titleLarge.copyWith(color: sc.muted)),
                      SizedBox(height: context.sp(6)),
                      Text(
                          "Sign in to access your full profile,\nhealth history and personalized plan.",
                          textAlign: TextAlign.center,
                          style: AppTextStyles.instance.bodySmall.copyWith(color: sc.muted)),
                      SizedBox(height: context.sp(16)),
                      PrimaryButton(
                        text: 'Sign In / Create Account',
                        onPressed: () => Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (_) =>  SignInPage()),
                            (route) => false),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: context.sp(16)),
              ],

              // ── إحصائيات (للمستخدم المسجّل فقط) ─────────────────────────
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
                        final hl     = stat.highlighted;
                        items.add(
                          Expanded(
                            child: Container(
                              padding: hl
                                  ? EdgeInsets.symmetric(vertical: context.sp(8))
                                  : EdgeInsets.zero,
                              decoration: hl
                                  ? BoxDecoration(
                                      gradient: LinearGradient(
                                          colors: [cs.primary, cs.secondary],
                                          begin: Alignment.topLeft,
                                          end:   Alignment.bottomRight),
                                      borderRadius: BorderRadius.circular(context.sp(14)),
                                    )
                                  : null,
                              child: Column(
                                children: [
                                  Text(stat.value,
                                      style: AppTextStyles.instance.displaySmall.copyWith(
                                          fontSize:     context.sp(26),
                                          fontWeight:   FontWeight.bold,
                                          color: hl ? AppColors.surface : sc.dark)),
                                  SizedBox(height: context.sp(2)),
                                  Text(stat.label,
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.instance.labelSmall.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: hl
                                              ? AppColors.surface.withValues(alpha: 0.85)
                                              : sc.muted,
                                          letterSpacing: 0.4)),
                                ],
                              ),
                            ),
                          ),
                        );
                        if (!isLast) {
                          items.add(Container(
                              width: 1, height: context.sp(40), color: sc.border));
                        }
                      }
                      return items;
                    }(),
                  ),
                ),
                SizedBox(height: context.sp(14)),

                // ── Health Summary Banner ─────────────────────────────────────
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: EdgeInsets.all(context.sp(16)),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                          colors: [cs.primary.withValues(alpha: 0.8), cs.primary],
                          begin: Alignment.topLeft,
                          end:   Alignment.bottomRight),
                      borderRadius: BorderRadius.circular(context.sp(18)),
                      boxShadow: [
                        BoxShadow(color: cs.primary.withValues(alpha: 0.3),
                            blurRadius: context.sp(16), offset: Offset(0, context.sp(6))),
                        BoxShadow(color: cs.primary.withValues(alpha: 0.12),
                            blurRadius: context.sp(6),  offset: Offset(0, context.sp(2))),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: context.sp(42), height: context.sp(42),
                          decoration: BoxDecoration(
                              color: cs.onPrimary.withValues(alpha: 0.12),
                              shape: BoxShape.circle),
                          child: Icon(Icons.bolt_rounded, color: cs.onPrimary, size: context.sp(24)),
                        ),
                        SizedBox(width: context.sp(12)),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Health Summary Report',
                                  style: AppTextStyles.instance.titleMedium
                                      .copyWith(color: cs.onPrimary, fontWeight: FontWeight.bold)),
                              SizedBox(height: context.sp(2)),
                              Text('Detailed spine health history',
                                  style: AppTextStyles.instance.bodySmall
                                      .copyWith(color: cs.onPrimary.withValues(alpha: 0.8))),
                            ],
                          ),
                        ),
                        Icon(Icons.chevron_right_rounded, color: cs.onPrimary, size: context.sp(22)),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: context.sp(20)),
              ],

              // ── أقسام الإعدادات ───────────────────────────────────────────
              ...ctrl.buildSections(context).map((section) {
                final isAccount = section.label == 'ACCOUNT SETTINGS';
                final isPrefs   = section.label == 'PREFERENCES';

                return Padding(
                  padding: EdgeInsets.only(bottom: context.sp(20)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                            left: context.sp(4), bottom: context.sp(8)),
                        child: Text(section.label,
                            style: AppTextStyles.instance.labelSmall.copyWith(
                                fontWeight: FontWeight.w700,
                                color: sc.muted,
                                letterSpacing: 1.2)),
                      ),
                      Card(
                        margin: EdgeInsets.zero,
                        child: Column(
                          children: [
                            if (isAccount) ...[
                              // Personal Information
                              ListTile(
                                leading: _settingsIcon(
                                    section.items[0].icon,
                                    section.items[0].iconColor ?? cs.primary, context),
                                title:    Text(section.items[0].title, style: AppTextStyles.instance.titleMedium),
                                subtitle: section.items[0].subtitle != null
                                    ? Text(section.items[0].subtitle!,
                                        style: AppTextStyles.instance.bodySmall.copyWith(color: sc.muted))
                                    : null,
                                trailing: Icon(Icons.chevron_right_rounded,
                                    size: context.sp(18), color: sc.muted),
                                onTap: section.items[0].onTap,
                              ),
                              const Divider(),
                              // Subscription
                              ListTile(
                                leading: _settingsIcon(
                                    section.items[1].icon,
                                    section.items[1].iconColor ?? cs.primary, context),
                                title:    Text(section.items[1].title, style: AppTextStyles.instance.titleMedium),
                                subtitle: section.items[1].subtitle != null
                                    ? Text(section.items[1].subtitle!,
                                        style: AppTextStyles.instance.bodySmall.copyWith(color: sc.muted))
                                    : null,
                                trailing: Icon(Icons.chevron_right_rounded,
                                    size: context.sp(18), color: sc.muted),
                                onTap: section.items[1].onTap,
                              ),
                              const Divider(),
                              // Notifications switch
                              SwitchListTile(
                                secondary: _settingsIcon(
                                    Icons.notifications_none_rounded, cs.primary, context),
                                title: Text('Notifications',
                                    style: AppTextStyles.instance.titleMedium),
                                value:     ctrl.notificationsOn,
                                onChanged: (_) => ctrl.toggleNotifications(),
                              ),
                            ] else if (isPrefs) ...[
                              // Dark Mode – يستخدم ThemeRippleSwitcher
                              const _DarkModeTile(),
                              const Divider(),
                              // Privacy & Security
                              ListTile(
                                leading: _settingsIcon(
                                    section.items[0].icon,
                                    section.items[0].iconColor ?? cs.primary, context),
                                title:    Text(section.items[0].title, style: AppTextStyles.instance.titleMedium),
                                subtitle: section.items[0].subtitle != null
                                    ? Text(section.items[0].subtitle!,
                                        style: AppTextStyles.instance.bodySmall.copyWith(color: sc.muted))
                                    : null,
                                trailing: Icon(Icons.chevron_right_rounded,
                                    size: context.sp(18), color: sc.muted),
                                onTap: section.items[0].onTap,
                              ),
                            ] else ...[
                              ...section.items.asMap().entries.map((e) {
                                final item   = e.value;
                                final isLast = e.key == section.items.length - 1;
                                return Column(
                                  children: [
                                    ListTile(
                                      leading: _settingsIcon(
                                          item.icon,
                                          item.iconColor ?? cs.primary, context),
                                      title:    Text(item.title, style: AppTextStyles.instance.titleMedium),
                                      subtitle: item.subtitle != null
                                          ? Text(item.subtitle!,
                                              style: AppTextStyles.instance.bodySmall
                                                  .copyWith(color: sc.muted))
                                          : null,
                                      trailing: Icon(Icons.chevron_right_rounded,
                                          size: context.sp(18), color: sc.muted),
                                      onTap: item.onTap,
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

              // ── تسجيل الخروج / حذف الحساب ────────────────────────────────
              if (!ctrl.isGuest) ...[
                GestureDetector(
                  onTap: () => _showLogoutDialog(context),
                  child: Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.logout_rounded, color: sc.red, size: context.sp(18)),
                        SizedBox(width: context.sp(6)),
                        Text('Log Out',
                            style: AppTextStyles.instance.titleLarge
                                .copyWith(color: sc.red, fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: context.sp(12)),
                GestureDetector(
                  onTap: () => _showDeleteAccountDialog(context),
                  child: Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.delete_forever_rounded, color: sc.muted, size: context.sp(14)),
                        SizedBox(width: context.sp(4)),
                        Text('Delete Account',
                            style: AppTextStyles.instance.bodySmall.copyWith(color: sc.muted)),
                      ],
                    ),
                  ),
                ),
              ],

              SizedBox(height: context.sp(12)),
              Center(
                child: Text('SPINE SCIENCE',
                    style: AppTextStyles.instance.labelSmall.copyWith(
                        color: sc.muted.withValues(alpha: 0.6),
                        letterSpacing: 2,
                        fontWeight: FontWeight.w600)),
              ),
              SizedBox(height: context.sp(16)),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  _DarkModeTile  –  يستخدم ThemeRippleSwitcher تماماً كما في نسختك الأصلية
// ─────────────────────────────────────────────────────────────────────────────

class _DarkModeTile extends StatelessWidget {
  const _DarkModeTile();

  @override
  Widget build(BuildContext context) {
    final themeCtrl = context.watch<ThemeController>();
    final cs        = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GestureDetector(
        onTapUp: (details) async {
          final box    = context.findRenderObject() as RenderBox;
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
            borderRadius: AppRadius.smdRadius,
          ),
          child: Row(
            children: [
              Container(
                width: 36, height: 36,
                decoration: BoxDecoration(
                    color: cs.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10)),
                child: Icon(
                  themeCtrl.isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                  color: cs.primary, size: 20,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text('Dark Mode',
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: cs.onSurface)),
              ),
              Switch.adaptive(
                value:     themeCtrl.isDark,
                onChanged: (_) => themeCtrl.toggleTheme(),
                activeThumbColor: cs.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}