// import 'package:flutter/material.dart';

// import 'app_colors.dart';
// import 'app_raduis.dart';
// import 'app_spacing.dart';

// class AppTheme {
//   AppTheme._();

//   static final lightTheme = ThemeData(
//     useMaterial3: true,

//     scaffoldBackgroundColor: AppColors.background,
//     primaryColor: AppColors.primaryBlue,

//     colorScheme: ColorScheme.fromSeed(
//       seedColor: AppColors.primaryBlue,
//       brightness: Brightness.light,
//     ),

//     appBarTheme: const AppBarTheme(
//       backgroundColor: Colors.transparent,
//       elevation: 0,
//       centerTitle: true,
//     ),

//     textTheme: TextTheme(
//       headlineLarge: TextStyle(
//         fontSize: 32,
//         fontWeight: FontWeight.bold,
//         color: AppColors.darkText,
//       ),
//       bodyLarge: TextStyle(fontSize: 16, color: AppColors.darkText),
//       bodyMedium: TextStyle(fontSize: 14, color: AppColors.mediumGray),
//     ),

//     cardTheme: CardThemeData(
//       color: AppColors.white,
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: AppRadius.instance.card),
//     ),

//     elevatedButtonTheme: ElevatedButtonThemeData(
//       style: ElevatedButton.styleFrom(
//         backgroundColor: AppColors.primaryBlue,
//         shape: RoundedRectangleBorder(borderRadius: AppRadius.instance.button),
//         padding: AppSpacing.instance.inputPadding,
//         elevation: 0,
//       ),
//     ),

//     inputDecorationTheme: InputDecorationTheme(
//       filled: true,
//       fillColor: AppColors.white,
//       contentPadding: AppSpacing.instance.inputPadding,
//       border: OutlineInputBorder(
//         borderRadius: AppRadius.instance.input,
//         borderSide: BorderSide.none,
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: AppRadius.instance.input,
//         borderSide: BorderSide.none,
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: AppRadius.instance.input,
//         borderSide: const BorderSide(color: AppColors.primaryBlue),
//       ),
//       // Error
//       errorBorder: OutlineInputBorder(
//         borderRadius: AppRadius.instance.input,
//         borderSide: const BorderSide(color: AppColors.heatRed),
//       ),
//       focusedErrorBorder: OutlineInputBorder(
//         borderRadius: AppRadius.instance.input,
//         borderSide: const BorderSide(color: AppColors.heatRed, width: 2),
//       ),
//       // Disabled
//       disabledBorder: OutlineInputBorder(
//         borderRadius: AppRadius.instance.input,
//         borderSide: const BorderSide(color: AppColors.border),
//       ),
//     ),

//     floatingActionButtonTheme: FloatingActionButtonThemeData(
//       backgroundColor: AppColors.primaryBlue,
//       shape: RoundedRectangleBorder(borderRadius: AppRadius.instance.button),
//     ),
//   );
// }
