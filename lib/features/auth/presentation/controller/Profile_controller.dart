import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

// ──────────────────────────────────────────────
//  Model classes
// ──────────────────────────────────────────────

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

// ──────────────────────────────────────────────
//  Controller
// ──────────────────────────────────────────────

class ProfileController extends ChangeNotifier {
  // ── Firebase references ──────────────────────
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ── State ────────────────────────────────────
  bool _isLoading = true;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  // User data from Firestore
  String _displayName = '';
  String _username = '';
  String _email = '';
  String _photoUrl = '';
  String _plan = 'FREE';
  int _totalScans = 0;
  int _healthScore = 0;
  int _monthStreak = 0;
  bool _notificationsOn = true;
  String _appVersion = '';
  String _cacheSize = '— MB';

  // ── Getters ──────────────────────────────────
  User? get _firebaseUser => _auth.currentUser;

  bool get isGuest => _firebaseUser == null || _firebaseUser!.isAnonymous;

  /// Returns the best available display name:
  /// Priority: Firestore displayName → Firestore username → Auth displayName → email prefix
  String get userName {
    if (isGuest) return 'Guest User';
    if (_displayName.isNotEmpty) return _displayName;
    if (_username.isNotEmpty) return _username;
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
    final name = userName.trim();
    final parts = name.split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return name.isNotEmpty ? name[0].toUpperCase() : 'U';
  }

  bool get isEmailVerified => _firebaseUser?.emailVerified ?? false;

  String get plan => isGuest ? 'GUEST' : _plan;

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

  String get cacheSize => _cacheSize;
  String get appVersion => _appVersion;
  bool get notificationsOn => _notificationsOn;

  List<StatItem> get stats => [
    StatItem(value: _totalScans.toString(), label: 'TOTAL\nSCANS'),
    StatItem(
      value: _healthScore.toString(),
      label: 'HEALTH\nSCORE',
      highlighted: true,
    ),
    StatItem(value: _monthStreak.toString(), label: 'MONTH\nSTREAK'),
  ];

  // ── Constructor ──────────────────────────────
  ProfileController() {
    _init();
  }

  // ── Initialisation ───────────────────────────

  Future<void> _init() async {
    _isLoading = true;
    _error = null;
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

  /// Fetches user profile from Firestore `users/{uid}`.
  ///
  /// Expected Firestore document structure:
  /// ```json
  /// {
  ///   "username":    "ayat",
  ///   "email":       "ayatkrymyd6@gmail.com",
  ///   "displayName": "Ayat Karimi",   // optional – falls back to username
  ///   "photoUrl":    "https://...",   // optional
  ///   "plan":        "FREE",          // optional – defaults to FREE
  ///   "notificationsOn": true         // optional – defaults to true
  /// }
  /// ```
  Future<void> _loadUserProfile() async {
    if (isGuest) return;

    final uid = _firebaseUser!.uid;
    final doc = await _firestore.collection('users').doc(uid).get();

    if (doc.exists) {
      final data = doc.data()!;

      // Support both "displayName" and "username" fields
      _displayName = (data['displayName'] as String? ?? '').trim();
      _username = (data['username'] as String? ?? '').trim();
      _email = (data['email'] as String? ?? '').trim();
      _photoUrl = (data['photoUrl'] as String? ?? '').trim();
      _plan = (data['plan'] as String? ?? 'FREE').toUpperCase();
      _notificationsOn = data['notificationsOn'] as bool? ?? true;
    } else {
      // Fall back to Firebase Auth data if Firestore doc doesn't exist yet.
      _displayName = _firebaseUser?.displayName ?? '';
      _email = _firebaseUser?.email ?? '';
      _photoUrl = _firebaseUser?.photoURL ?? '';
    }
  }

  /// Fetches scan/health stats from Firestore `users/{uid}/stats/summary`.
  ///
  /// Expected Firestore document structure:
  /// ```json
  /// {
  ///   "totalScans":  12,
  ///   "healthScore": 85,
  ///   "monthStreak": 6
  /// }
  /// ```
  Future<void> _loadUserStats() async {
    if (isGuest) return;

    final uid = _firebaseUser!.uid;
    final doc = await _firestore
        .collection('users')
        .doc(uid)
        .collection('stats')
        .doc('summary')
        .get();

    if (doc.exists) {
      final data = doc.data()!;
      _totalScans = (data['totalScans'] as num? ?? 0).toInt();
      _healthScore = (data['healthScore'] as num? ?? 0).toInt();
      _monthStreak = (data['monthStreak'] as num? ?? 0).toInt();
    }
  }

  Future<void> _loadAppVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();
      _appVersion = '${info.version} (Build ${info.buildNumber})';
    } catch (_) {
      _appVersion = 'Unknown';
    }
  }

  Future<void> _loadCacheSize() async {
    _cacheSize = '— MB';
  }

  // ── Public methods ───────────────────────────

  Future<void> refresh() => _init();

  Future<void> toggleNotifications() async {
    _notificationsOn = !_notificationsOn;
    notifyListeners();

    if (!isGuest) {
      await _firestore.collection('users').doc(_firebaseUser!.uid).update({
        'notificationsOn': _notificationsOn,
      });
    }
  }

  Future<void> clearCache() async {
    // TODO: implement real cache clearing with path_provider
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

  // ── Settings sections ────────────────────────
  List<SettingsSection> buildSections(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return [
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
            iconColor: cs.error,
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
            subtitle: cacheSize,
            onTap: clearCache,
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
  }
}
