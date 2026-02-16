import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class JollofWarsTheme {
  static const Color primary = Color(0xFFFF9F1C);
  static const Color primaryDark = Color(0xFFE08A15);
  static const Color backgroundLight = Color(0xFFF8F7F5);
  static const Color backgroundDark = Color(0xFF121418);
  static const Color surface = Color(0xFF1F2933);
  static const Color muted = Color(0xFF9AA5B1);
  static const Color destructive = Color(0xFFE12D39);
  static const Color success = Color(0xFF2ECC71);
  static const Color textMain = Color(0xFFF5F7FA);
  static const Color challengerBlue = Color(0xFF2980B9);

  static ThemeData get darkTheme {
    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: backgroundDark,
      primaryColor: primary,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        secondary: primaryDark,
        surface: surface,
        background: backgroundDark,
        error: destructive,
        onPrimary: Colors.black,
        onSecondary: Colors.white,
        onSurface: textMain,
        onBackground: textMain,
        onError: Colors.white,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.anton(
          fontSize: 56,
          fontWeight: FontWeight.bold,
          color: textMain,
          height: 0.9,
        ),
        displayMedium: GoogleFonts.anton(
          fontSize: 48,
          fontWeight: FontWeight.bold,
          color: textMain,
        ),
        displaySmall: GoogleFonts.anton(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: textMain,
        ),
        headlineLarge: GoogleFonts.spaceMono(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: textMain,
        ),
        headlineMedium: GoogleFonts.spaceMono(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: textMain,
        ),
        headlineSmall: GoogleFonts.spaceMono(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: textMain,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: textMain,
        ),
        titleMedium: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: textMain,
        ),
        titleSmall: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: textMain,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          color: textMain,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          color: textMain,
        ),
        labelLarge: GoogleFonts.spaceMono(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: textMain,
        ),
        labelMedium: GoogleFonts.spaceMono(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: muted,
        ),
        labelSmall: GoogleFonts.spaceMono(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: muted,
        ),
      ),
      iconTheme: const IconThemeData(
        color: textMain,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primary,
        foregroundColor: Colors.black,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: primary,
        unselectedItemColor: muted,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
