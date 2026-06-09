import 'package:flutter/material.dart';

class AppTheme {
  // Colors - Defined as static const for use in theme definitions
  static const Color primarySlate = Color(0xFF0F172A);
  static const Color surfaceCard = Color(0xFF1E293B);
  static const Color accentSky = Color(0xFF38BDF8);
  static const Color successGreen = Color(0xFF22C55E);
  static const Color mutedLabel = Color(0xFF94A3B8);
  static const Color errorRed = Color(0xFFEF4444);
  static const Color whiteText = Color(0xFFF8FAFC);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: primarySlate,
      colorScheme: const ColorScheme.dark(
        primary: accentSky,
        surface: surfaceCard,
        onSurface: whiteText,
        secondary: accentSky,
        error: errorRed,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: primarySlate,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: whiteText,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      cardTheme: CardThemeData(
        color: surfaceCard,
        elevation: 2,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accentSky,
          foregroundColor: primarySlate,
          minimumSize: const Size(double.infinity, 54),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(color: whiteText, fontWeight: FontWeight.bold, fontSize: 32),
        headlineMedium: TextStyle(color: whiteText, fontWeight: FontWeight.bold, fontSize: 24),
        titleLarge: TextStyle(color: whiteText, fontWeight: FontWeight.w600, fontSize: 18),
        bodyLarge: TextStyle(color: whiteText, fontSize: 16),
        bodyMedium: TextStyle(color: mutedLabel, fontSize: 14),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: surfaceCard,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: accentSky, width: 2),
        ),
        hintStyle: TextStyle(color: mutedLabel),
      ),
    );
  }
}
