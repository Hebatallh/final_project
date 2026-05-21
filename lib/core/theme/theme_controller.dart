import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController {
  static const _key = 'theme_mode';

  static ValueNotifier<ThemeMode> themeMode =
      ValueNotifier(ThemeMode.light);

  static bool get isDark => themeMode.value == ThemeMode.dark;

  /// init (يستدعى في main)
  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();

    final saved = prefs.getString(_key);

    if (saved == 'dark') {
      themeMode.value = ThemeMode.dark;
    } else if (saved == 'light') {
      themeMode.value = ThemeMode.light;
    } else {
      // Auto mode حسب الوقت
      final hour = DateTime.now().hour;
      themeMode.value =
          (hour >= 19 || hour <= 6)
              ? ThemeMode.dark
              : ThemeMode.light;
    }
  }

  static Future<void> toggle() async {
    final prefs = await SharedPreferences.getInstance();

    if (themeMode.value == ThemeMode.dark) {
      themeMode.value = ThemeMode.light;
      prefs.setString(_key, 'light');
    } else {
      themeMode.value = ThemeMode.dark;
      prefs.setString(_key, 'dark');
    }
  }
}