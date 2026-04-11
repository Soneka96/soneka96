import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'color_palette.dart';

class AppTheme {
  AppTheme._();

  static ThemeData darkTheme() {
    ThemeData base = ThemeData.dark();
    return base.copyWith(
      scaffoldBackgroundColor: ColorPalette.bg,
      colorScheme: const ColorScheme.dark(
        brightness: Brightness.dark,
        primary: ColorPalette.accent,
        secondary: ColorPalette.accent2,
        surface: ColorPalette.bgCard,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: ColorPalette.text,
      ),
      textTheme: GoogleFonts.interTextTheme(base.textTheme).copyWith(
        bodyLarge: GoogleFonts.inter(color: ColorPalette.text),
        bodyMedium: GoogleFonts.inter(color: ColorPalette.text),
        bodySmall: GoogleFonts.inter(color: ColorPalette.muted),
        titleLarge: GoogleFonts.inter(
          color: ColorPalette.text,
          fontWeight: FontWeight.bold,
        ),
        titleMedium: GoogleFonts.inter(
          color: ColorPalette.text,
          fontWeight: FontWeight.w600,
        ),
        titleSmall: GoogleFonts.inter(
          color: ColorPalette.text,
          fontWeight: FontWeight.w500,
        ),
        headlineLarge: GoogleFonts.inter(
          color: ColorPalette.text,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: GoogleFonts.inter(
          color: ColorPalette.text,
          fontWeight: FontWeight.bold,
        ),
        labelSmall: GoogleFonts.inter(color: ColorPalette.muted),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardTheme: const CardThemeData(
        color: ColorPalette.bgCard,
        elevation: 0,
      ),
      dividerTheme: const DividerThemeData(
        color: ColorPalette.border,
        thickness: 1,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorPalette.accent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ColorPalette.text,
          side: const BorderSide(color: ColorPalette.border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        ),
      ),
    );
  }
}
