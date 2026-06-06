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

  static ColorScheme _buildLightColorScheme() => ColorScheme.light(
    primary: AppColors.primary,
    onPrimary: Colors.white,
    primaryContainer: const Color(0xFFB3DDFF),
    onPrimaryContainer: AppColors.primary,
    secondary: AppColors.secondary,
    onSecondary: Colors.black,
    secondaryContainer: const Color(0xFFB3FFF0),
    onSecondaryContainer: AppColors.secondary,
    tertiary: AppColors.secondary,
    surface: AppColors.surface,
    onSurface: AppColors.textPrimary,
    onSurfaceVariant: AppColors.textSecondary,
    outline: AppColors.border,
    outlineVariant: AppColors.border,
    error: AppColors.error,
    onError: Colors.white,
    surfaceContainerHighest: AppColors.inputFill,
    shadow: Colors.black,
  );

  static ColorScheme _buildDarkColorScheme() => ColorScheme.dark(
    primary: AppColorsDark.primary,
    onPrimary: Colors.black,
    primaryContainer: const Color(0xFF003355),
    onPrimaryContainer: AppColorsDark.primary,
    secondary: AppColorsDark.secondary,
    onSecondary: Colors.black,
    secondaryContainer: const Color(0xFF003D3D),
    onSecondaryContainer: AppColorsDark.secondary,
    tertiary: AppColorsDark.secondary,
    surface: AppColorsDark.surface,
    onSurface: AppColorsDark.textPrimary,
    onSurfaceVariant: AppColorsDark.textSecondary,
    outline: AppColorsDark.border,
    outlineVariant: AppColorsDark.border,
    error: AppColorsDark.error,
    onError: Colors.white,
    surfaceContainerHighest: AppColorsDark.inputFill,
    shadow: Colors.black,
  );

  static ElevatedButtonThemeData _buildElevatedButtonTheme(ColorScheme cs) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: cs.primary,
        foregroundColor: cs.onPrimary,
        disabledBackgroundColor: cs.onSurface.withValues(alpha: 0.12),
        disabledForegroundColor: cs.onSurface.withValues(alpha: 0.38),
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: GoogleFonts.urbanist(fontSize: 15, fontWeight: FontWeight.w700, letterSpacing: 0.3),
      ),
    );
  }

  static OutlinedButtonThemeData _buildOutlinedButtonTheme(ColorScheme cs) {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: cs.primary,
        side: BorderSide(color: cs.primary.withValues(alpha: 0.4)),
        disabledForegroundColor: cs.onSurface.withValues(alpha: 0.38),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: GoogleFonts.urbanist(fontSize: 15, fontWeight: FontWeight.w700, letterSpacing: 0.3),
      ),
    );
  }

  static TextButtonThemeData _buildTextButtonTheme(ColorScheme cs) {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: cs.primary,
        disabledForegroundColor: cs.onSurface.withValues(alpha: 0.38),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: GoogleFonts.urbanist(fontSize: 14, fontWeight: FontWeight.w600),
      ),
    );
  }

  static ThemeData buildLightTheme() {
    final cs = _buildLightColorScheme();
    final base = GoogleFonts.urbanist();
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.primary,
      colorScheme: cs,
      textTheme: TextTheme(
        displayLarge: base.copyWith(fontSize: 48, fontWeight: FontWeight.bold, letterSpacing: 1.2, height: 1.2, color: cs.onSurface),
        displayMedium: base.copyWith(fontSize: 30, fontWeight: FontWeight.bold, letterSpacing: 2, height: 1.25, color: cs.onSurface),
        displaySmall: base.copyWith(fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: -0.5, height: 1.35, color: cs.onSurface),
        headlineMedium: base.copyWith(fontSize: 22, fontWeight: FontWeight.bold, height: 1.3, color: cs.onSurface),
        headlineSmall: base.copyWith(fontSize: 18, fontWeight: FontWeight.w700, height: 1.3, color: cs.onSurface),
        titleLarge: base.copyWith(fontSize: 16, fontWeight: FontWeight.w600, height: 1.4, color: cs.onSurface),
        titleMedium: base.copyWith(fontSize: 14, fontWeight: FontWeight.w600, height: 1.4, color: cs.onSurface),
        bodyLarge: base.copyWith(fontSize: 16, fontWeight: FontWeight.w500, letterSpacing: 0.2, height: 1.8, color: cs.onSurface),
        bodyMedium: base.copyWith(fontSize: 14, fontWeight: FontWeight.w500, height: 1.4, color: cs.onSurface),
        bodySmall: base.copyWith(fontSize: 12, fontWeight: FontWeight.w500, height: 1.3, color: cs.onSurface),
        labelLarge: base.copyWith(fontSize: 13, fontWeight: FontWeight.w700, letterSpacing: 0.3, height: 1.3, color: cs.onSurface),
        labelMedium: base.copyWith(fontSize: 12, fontWeight: FontWeight.w500, height: 1.3, color: cs.onSurface),
        labelSmall: base.copyWith(fontSize: 10, fontWeight: FontWeight.w500, height: 1.3, color: cs.onSurface),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        color: cs.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      elevatedButtonTheme: _buildElevatedButtonTheme(cs),
      outlinedButtonTheme: _buildOutlinedButtonTheme(cs),
      textButtonTheme: _buildTextButtonTheme(cs),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cs.surfaceContainerHighest,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: cs.primary)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: cs.error)),
        focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: cs.error, width: 2)),
        disabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: cs.outlineVariant)),
        hintStyle: base.copyWith(fontSize: 15, fontWeight: FontWeight.normal, color: AppColors.textHint),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: cs.surface,
        selectedItemColor: cs.primary,
        unselectedItemColor: cs.outlineVariant,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      dividerTheme: DividerThemeData(
        color: cs.outlineVariant,
        thickness: 0.5,
        space: 0,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: cs.primary,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: cs.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      iconTheme: IconThemeData(
        color: cs.onSurface,
        size: 24,
      ),
      primaryIconTheme: IconThemeData(
        color: cs.primary,
        size: 24,
      ),
      canvasColor: AppColors.background,
      popupMenuTheme: PopupMenuThemeData(
        color: cs.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return cs.primary;
          return cs.outlineVariant;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return cs.primary.withValues(alpha: 0.3);
          return cs.outlineVariant.withValues(alpha: 0.3);
        }),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: cs.onSurface,
        contentTextStyle: TextStyle(color: cs.surface),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: cs.surface,
        dialBackgroundColor: AppColors.background,
        dialHandColor: cs.primary,
        hourMinuteColor: cs.surfaceContainerHighest,
        dayPeriodColor: cs.surfaceContainerHighest,
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: cs.surface,
        headerBackgroundColor: cs.primary,
        headerForegroundColor: cs.onPrimary,
        dayForegroundColor: WidgetStatePropertyAll(cs.onSurface),
        todayForegroundColor: WidgetStatePropertyAll(cs.onSurface),
        todayBackgroundColor: WidgetStatePropertyAll(cs.primary.withValues(alpha: 0.1)),
      ),
    );
  }

  static ThemeData buildDarkTheme() {
    final cs = _buildDarkColorScheme();
    final base = GoogleFonts.urbanist();
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColorsDark.background,
      primaryColor: AppColorsDark.primary,
      colorScheme: cs,
      textTheme: TextTheme(
        displayLarge: base.copyWith(fontSize: 48, fontWeight: FontWeight.bold, letterSpacing: 1.2, height: 1.2, color: cs.onSurface),
        displayMedium: base.copyWith(fontSize: 30, fontWeight: FontWeight.bold, letterSpacing: 2, height: 1.25, color: cs.onSurface),
        displaySmall: base.copyWith(fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: -0.5, height: 1.35, color: cs.onSurface),
        headlineMedium: base.copyWith(fontSize: 22, fontWeight: FontWeight.bold, height: 1.3, color: cs.onSurface),
        headlineSmall: base.copyWith(fontSize: 18, fontWeight: FontWeight.w700, height: 1.3, color: cs.onSurface),
        titleLarge: base.copyWith(fontSize: 16, fontWeight: FontWeight.w600, height: 1.4, color: cs.onSurface),
        titleMedium: base.copyWith(fontSize: 14, fontWeight: FontWeight.w600, height: 1.4, color: cs.onSurface),
        bodyLarge: base.copyWith(fontSize: 16, fontWeight: FontWeight.w500, letterSpacing: 0.2, height: 1.8, color: cs.onSurface),
        bodyMedium: base.copyWith(fontSize: 14, fontWeight: FontWeight.w500, height: 1.4, color: cs.onSurface),
        bodySmall: base.copyWith(fontSize: 12, fontWeight: FontWeight.w500, height: 1.3, color: cs.onSurface),
        labelLarge: base.copyWith(fontSize: 13, fontWeight: FontWeight.w700, letterSpacing: 0.3, height: 1.3, color: cs.onSurface),
        labelMedium: base.copyWith(fontSize: 12, fontWeight: FontWeight.w500, height: 1.3, color: cs.onSurface),
        labelSmall: base.copyWith(fontSize: 10, fontWeight: FontWeight.w500, height: 1.3, color: cs.onSurface),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        color: cs.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      elevatedButtonTheme: _buildElevatedButtonTheme(cs),
      outlinedButtonTheme: _buildOutlinedButtonTheme(cs),
      textButtonTheme: _buildTextButtonTheme(cs),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cs.surfaceContainerHighest,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: cs.primary)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: cs.error)),
        focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: cs.error, width: 2)),
        disabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: cs.outlineVariant)),
        hintStyle: base.copyWith(fontSize: 15, fontWeight: FontWeight.normal, color: AppColorsDark.textHint),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: cs.surface,
        selectedItemColor: cs.primary,
        unselectedItemColor: cs.outlineVariant,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      dividerTheme: DividerThemeData(
        color: cs.outlineVariant,
        thickness: 0.5,
        space: 0,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: cs.primary,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: cs.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      iconTheme: IconThemeData(
        color: cs.onSurface,
        size: 24,
      ),
      primaryIconTheme: IconThemeData(
        color: cs.primary,
        size: 24,
      ),
      canvasColor: AppColorsDark.background,
      popupMenuTheme: PopupMenuThemeData(
        color: cs.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return cs.primary;
          return cs.outlineVariant;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return cs.primary.withValues(alpha: 0.3);
          return cs.outlineVariant.withValues(alpha: 0.3);
        }),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: cs.onSurface,
        contentTextStyle: TextStyle(color: cs.surface),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: cs.surface,
        dialBackgroundColor: AppColorsDark.background,
        dialHandColor: cs.primary,
        hourMinuteColor: cs.surfaceContainerHighest,
        dayPeriodColor: cs.surfaceContainerHighest,
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: cs.surface,
        headerBackgroundColor: cs.primary,
        headerForegroundColor: cs.onPrimary,
        dayForegroundColor: WidgetStatePropertyAll(cs.onSurface),
        todayForegroundColor: WidgetStatePropertyAll(cs.onSurface),
        todayBackgroundColor: WidgetStatePropertyAll(cs.primary.withValues(alpha: 0.1)),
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