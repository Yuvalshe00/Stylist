import 'package:flutter/material.dart';

class AppColors {
  static const background = Color(0xFF131313);
  static const surface = Color(0xFF201F1F);
  static const surfaceHigh = Color(0xFF2A2A2A);
  static const primary = Color(0xFF00E0FF);
  static const primarySoft = Color(0xFFBAF2FF);
  static const pink = Color(0xFFFF4081);
  static const cyan = Color(0xFF00DAF8);
  static const gold = Color(0xFFF5D9FF);
  static const muted = Color(0xFF859397);
  static const text = Color(0xFFE5E2E1);
}

ThemeData buildAppTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.cyan,
      brightness: Brightness.dark,
      primary: AppColors.primary,
      secondary: AppColors.pink,
      surface: AppColors.surface,
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(fontWeight: FontWeight.w800, color: AppColors.text),
      headlineMedium: TextStyle(fontWeight: FontWeight.w700, color: AppColors.text),
      titleLarge: TextStyle(fontWeight: FontWeight.w700, color: AppColors.text),
      bodyMedium: TextStyle(color: AppColors.text),
    ),
    useMaterial3: true,
  );
}

BoxDecoration glassDecoration({double radius = 24}) {
  return BoxDecoration(
    color: AppColors.surface.withValues(alpha: 0.58),
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(color: Colors.white.withValues(alpha: 0.11)),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.22),
        blurRadius: 24,
        offset: const Offset(0, 14),
      ),
    ],
  );
}

InputDecoration inputDecoration(String hint) {
  return InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: AppColors.muted),
    filled: true,
    fillColor: const Color(0xFF0E0E0E).withValues(alpha: 0.72),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(22),
      borderSide: const BorderSide(color: Colors.white12),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(22),
      borderSide: const BorderSide(color: AppColors.primary),
    ),
  );
}
