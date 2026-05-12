import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  // 🔥 Title كبير (Login Page)
  static TextStyle title = GoogleFonts.urbanist(
    fontSize: 42,
    fontWeight: FontWeight.bold,
    letterSpacing: 2,
  );

  // 🔥 Subtitle (Welcome Back)
  static TextStyle subtitle = GoogleFonts.urbanist(
    fontSize: 18,
    fontWeight: FontWeight.w500,
  );

  // 🔥 input text داخل TextField
  static TextStyle inputText = GoogleFonts.urbanist(
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );

  // 🔥 hint text
  static TextStyle hintText = GoogleFonts.urbanist(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.inputFill,
  );

  // 🔥 small text (Forgot password / footer)
  static TextStyle small = GoogleFonts.urbanist(
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );
  static TextStyle authInputText() {
    return const TextStyle(
      color: AppColors.darkText,
      fontSize: 14,
      fontWeight: FontWeight.w500,
    );
  }

  // تنسيق نص التلميح (Hint)
  static TextStyle authHintText() {
    return TextStyle(
      color: AppColors.darkText.withValues(alpha: 0.4), // لون باهت قليلاً
      fontSize: 14,
      fontWeight: FontWeight.w400,
    );
  }
}
