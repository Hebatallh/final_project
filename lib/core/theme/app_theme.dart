import 'package:flutter/material.dart';

class AppTheme {
  static const _blueLight   = Color(0xFF2196F3);
  static const _purpleDark  = Color(0xFF7C4DFF);
  static const _teal        = Color(0xFF00BCD4);

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _blueLight,
      brightness: Brightness.light,
      primary: _blueLight,
      secondary: _teal,
      surface: Colors.white,
      onSurface: const Color(0xFF1A1A1A),
      onSurfaceVariant: const Color(0xFF6B7280),
      surfaceContainerLow: const Color(0xFFF5F7FA),
      shadow: Colors.black,
    ),
    scaffoldBackgroundColor: const Color(0xFFF5F7FA),
    cardColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: Color(0xFF1A1A1A),
      elevation: 0,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: _blueLight.withValues(alpha: 0.15),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: _blueLight);
        }
        return const IconThemeData(color: Color(0xFF9E9E9E));
      }),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const TextStyle(
            color: _blueLight,
            fontWeight: FontWeight.w600,
            fontSize: 11,
          );
        }
        return const TextStyle(color: Color(0xFF9E9E9E), fontSize: 11);
      }),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected) ? _blueLight : Colors.white),
      trackColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected)
              ? _blueLight.withValues(alpha: 0.5)
              : Colors.grey[300]),
    ),
    dividerColor: const Color(0xFFEEEEEE),
    extensions: const [AppColors.light],
  );

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _purpleDark,
      brightness: Brightness.dark,
      primary: _purpleDark,
      secondary: _teal,
      surface: const Color(0xFF1E1E2E),
      onSurface: const Color(0xFFE8E8F0),
      onSurfaceVariant: const Color(0xFF9E9EBE),
      surfaceContainerLow: const Color(0xFF252535),
      shadow: Colors.black,
    ),
    scaffoldBackgroundColor: const Color(0xFF12121F),
    cardColor: const Color(0xFF1E1E2E),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1E1E2E),
      foregroundColor: Color(0xFFE8E8F0),
      elevation: 0,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: const Color(0xFF1E1E2E),
      indicatorColor: _purpleDark.withValues(alpha: 0.25),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: _purpleDark);
        }
        return const IconThemeData(color: Color(0xFF6B6B8E));
      }),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const TextStyle(
            color: _purpleDark,
            fontWeight: FontWeight.w600,
            fontSize: 11,
          );
        }
        return const TextStyle(color: Color(0xFF6B6B8E), fontSize: 11);
      }),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected) ? _purpleDark : Colors.white60),
      trackColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected)
              ? _purpleDark.withValues(alpha: 0.5)
              : Colors.white12),
    ),
    dividerColor: const Color(0xFF2A2A3E),
    extensions: const [AppColors.dark],
  );
}

@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.gradientStart,
    required this.gradientEnd,
    required this.cardShadow,
    required this.success,
    required this.error,
    required this.accentBlue,
  });

  final Color gradientStart;
  final Color gradientEnd;
  final Color cardShadow;
  final Color success;
  final Color error;
  final Color accentBlue;

  static const light = AppColors(
    gradientStart: Color(0xFF1565C0),
    gradientEnd:   Color(0xFF00ACC1),
    cardShadow:    Color(0x14000000),
    success:       Color(0xFF4CAF50),
    error:         Color(0xFFEF5350),
    accentBlue:    Color(0xFF2196F3),
  );

  static const dark = AppColors(
    gradientStart: Color(0xFF2D1B69),
    gradientEnd:   Color(0xFF7C4DFF),
    cardShadow:    Color(0x40000000),
    success:       Color(0xFF66BB6A),
    error:         Color(0xFFEF5350),
    accentBlue:    Color(0xFF7C4DFF),
  );

  @override
  AppColors copyWith({
    Color? gradientStart,
    Color? gradientEnd,
    Color? cardShadow,
    Color? success,
    Color? error,
    Color? accentBlue,
  }) => AppColors(
    gradientStart: gradientStart ?? this.gradientStart,
    gradientEnd:   gradientEnd   ?? this.gradientEnd,
    cardShadow:    cardShadow    ?? this.cardShadow,
    success:       success       ?? this.success,
    error:         error         ?? this.error,
    accentBlue:    accentBlue    ?? this.accentBlue,
  );

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      gradientStart: Color.lerp(gradientStart, other.gradientStart, t)!,
      gradientEnd:   Color.lerp(gradientEnd,   other.gradientEnd,   t)!,
      cardShadow:    Color.lerp(cardShadow,    other.cardShadow,    t)!,
      success:       Color.lerp(success,       other.success,       t)!,
      error:         Color.lerp(error,         other.error,         t)!,
      accentBlue:    Color.lerp(accentBlue,    other.accentBlue,    t)!,
    );
  }
}
