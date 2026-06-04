import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_colors.dart';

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

  static ThemeData buildLightTheme() {
    final base = GoogleFonts.urbanist();
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.primary,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
        surface: AppColors.surface,
      ),
      textTheme: TextTheme(
        displayLarge: base.copyWith(fontSize: 48, fontWeight: FontWeight.bold, letterSpacing: 1.2, height: 1.2, color: AppColors.textPrimary),
        displayMedium: base.copyWith(fontSize: 30, fontWeight: FontWeight.bold, letterSpacing: 2, height: 1.25, color: AppColors.textPrimary),
        displaySmall: base.copyWith(fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: -0.5, height: 1.35, color: AppColors.textPrimary),
        headlineMedium: base.copyWith(fontSize: 22, fontWeight: FontWeight.bold, height: 1.3, color: AppColors.textPrimary),
        headlineSmall: base.copyWith(fontSize: 18, fontWeight: FontWeight.w700, height: 1.3, color: AppColors.textPrimary),
        titleLarge: base.copyWith(fontSize: 16, fontWeight: FontWeight.w600, height: 1.4, color: AppColors.textPrimary),
        titleMedium: base.copyWith(fontSize: 14, fontWeight: FontWeight.w600, height: 1.4, color: AppColors.textPrimary),
        bodyLarge: base.copyWith(fontSize: 16, fontWeight: FontWeight.w500, letterSpacing: 0.2, height: 1.8, color: AppColors.textPrimary),
        bodyMedium: base.copyWith(fontSize: 14, fontWeight: FontWeight.w500, height: 1.4, color: AppColors.textSecondary),
        bodySmall: base.copyWith(fontSize: 12, fontWeight: FontWeight.w500, height: 1.3, color: AppColors.textSecondary),
        labelLarge: base.copyWith(fontSize: 13, fontWeight: FontWeight.w700, letterSpacing: 0.3, height: 1.3, color: AppColors.textPrimary),
        labelMedium: base.copyWith(fontSize: 12, fontWeight: FontWeight.w500, height: 1.3, color: AppColors.textSecondary),
        labelSmall: base.copyWith(fontSize: 10, fontWeight: FontWeight.w500, height: 1.3, color: AppColors.textSecondary),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.inputFill,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.primary)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.error)),
        focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.error, width: 2)),
        disabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.border)),
        hintStyle: base.copyWith(fontSize: 15, fontWeight: FontWeight.normal, color: AppColors.textHint),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.tabActive,
        unselectedItemColor: AppColors.tabInactive,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 0.5,
        space: 0,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      iconTheme: const IconThemeData(
        color: AppColors.textPrimary,
        size: 24,
      ),
      primaryIconTheme: const IconThemeData(
        color: AppColors.primary,
        size: 24,
      ),
      canvasColor: AppColors.background,
      popupMenuTheme: const PopupMenuThemeData(
        color: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return AppColors.primary;
          return AppColors.border;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return AppColors.primary.withValues(alpha: 0.3);
          return AppColors.border.withValues(alpha: 0.3);
        }),
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: AppColors.textPrimary,
        contentTextStyle: TextStyle(color: AppColors.surface),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
      ),
      timePickerTheme: const TimePickerThemeData(
        backgroundColor: AppColors.surface,
        dialBackgroundColor: AppColors.background,
        dialHandColor: AppColors.primary,
        hourMinuteColor: AppColors.inputFill,
        dayPeriodColor: AppColors.inputFill,
      ),
      datePickerTheme: const DatePickerThemeData(
        backgroundColor: AppColors.surface,
        headerBackgroundColor: AppColors.primary,
        headerForegroundColor: Colors.white,
        dayForegroundColor: WidgetStatePropertyAll(AppColors.textPrimary),
        todayForegroundColor: WidgetStatePropertyAll(AppColors.textPrimary),
        todayBackgroundColor: WidgetStatePropertyAll(Color(0x1A0091DA)),
      ),
    );
  }

  static ThemeData buildDarkTheme() {
    final base = GoogleFonts.urbanist();
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColorsDark.background,
      primaryColor: AppColorsDark.primary,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColorsDark.primary,
        brightness: Brightness.dark,
        surface: AppColorsDark.surface,
      ),
      textTheme: TextTheme(
        displayLarge: base.copyWith(fontSize: 48, fontWeight: FontWeight.bold, letterSpacing: 1.2, height: 1.2, color: AppColorsDark.textPrimary),
        displayMedium: base.copyWith(fontSize: 30, fontWeight: FontWeight.bold, letterSpacing: 2, height: 1.25, color: AppColorsDark.textPrimary),
        displaySmall: base.copyWith(fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: -0.5, height: 1.35, color: AppColorsDark.textPrimary),
        headlineMedium: base.copyWith(fontSize: 22, fontWeight: FontWeight.bold, height: 1.3, color: AppColorsDark.textPrimary),
        headlineSmall: base.copyWith(fontSize: 18, fontWeight: FontWeight.w700, height: 1.3, color: AppColorsDark.textPrimary),
        titleLarge: base.copyWith(fontSize: 16, fontWeight: FontWeight.w600, height: 1.4, color: AppColorsDark.textPrimary),
        titleMedium: base.copyWith(fontSize: 14, fontWeight: FontWeight.w600, height: 1.4, color: AppColorsDark.textPrimary),
        bodyLarge: base.copyWith(fontSize: 16, fontWeight: FontWeight.w500, letterSpacing: 0.2, height: 1.8, color: AppColorsDark.textPrimary),
        bodyMedium: base.copyWith(fontSize: 14, fontWeight: FontWeight.w500, height: 1.4, color: AppColorsDark.textSecondary),
        bodySmall: base.copyWith(fontSize: 12, fontWeight: FontWeight.w500, height: 1.3, color: AppColorsDark.textSecondary),
        labelLarge: base.copyWith(fontSize: 13, fontWeight: FontWeight.w700, letterSpacing: 0.3, height: 1.3, color: AppColorsDark.textPrimary),
        labelMedium: base.copyWith(fontSize: 12, fontWeight: FontWeight.w500, height: 1.3, color: AppColorsDark.textSecondary),
        labelSmall: base.copyWith(fontSize: 10, fontWeight: FontWeight.w500, height: 1.3, color: AppColorsDark.textSecondary),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        color: AppColorsDark.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColorsDark.inputFill,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColorsDark.primary)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColorsDark.error)),
        focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColorsDark.error, width: 2)),
        disabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColorsDark.border)),
        hintStyle: base.copyWith(fontSize: 15, fontWeight: FontWeight.normal, color: AppColorsDark.textHint),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColorsDark.surface,
        selectedItemColor: AppColorsDark.tabActive,
        unselectedItemColor: AppColorsDark.tabInactive,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColorsDark.divider,
        thickness: 0.5,
        space: 0,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColorsDark.primary,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColorsDark.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      iconTheme: const IconThemeData(
        color: AppColorsDark.textPrimary,
        size: 24,
      ),
      primaryIconTheme: const IconThemeData(
        color: AppColorsDark.primary,
        size: 24,
      ),
      canvasColor: AppColorsDark.background,
      popupMenuTheme: const PopupMenuThemeData(
        color: AppColorsDark.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return AppColorsDark.primary;
          return AppColorsDark.border;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return AppColorsDark.primary.withValues(alpha: 0.3);
          return AppColorsDark.border.withValues(alpha: 0.3);
        }),
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: AppColorsDark.textPrimary,
        contentTextStyle: TextStyle(color: AppColorsDark.surface),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
      ),
      timePickerTheme: const TimePickerThemeData(
        backgroundColor: AppColorsDark.surface,
        dialBackgroundColor: AppColorsDark.background,
        dialHandColor: AppColorsDark.primary,
        hourMinuteColor: AppColorsDark.inputFill,
        dayPeriodColor: AppColorsDark.inputFill,
      ),
      datePickerTheme: const DatePickerThemeData(
        backgroundColor: AppColorsDark.surface,
        headerBackgroundColor: AppColorsDark.primary,
        headerForegroundColor: Colors.white,
        dayForegroundColor: WidgetStatePropertyAll(AppColorsDark.textPrimary),
        todayForegroundColor: WidgetStatePropertyAll(AppColorsDark.textPrimary),
        todayBackgroundColor: WidgetStatePropertyAll(Color(0x1A4FC3F7)),
      ),
    );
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