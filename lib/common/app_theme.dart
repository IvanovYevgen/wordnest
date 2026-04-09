import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Design system colors from DESIGN_SYSTEM.md
class AppColors {
  static const primary = Color(0xFF0D9488); // Teal
  static const primaryLight = Color(0xFF14B8A6);
  static const accent = Color(0xFFF43F5E); // Coral
  static const background = Color(0xFFF0FDF4); // Mint
  static const profileBg = Color(0xFF262135); // Purple
  static const profileCard = Color(0xFF3E324A);
}

/// App-wide theme following the design system.
class AppTheme {
  static ThemeData light() {
    final textTheme = GoogleFonts.robotoTextTheme();
    final headlineFont = GoogleFonts.robotoFlexTextTheme();

    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        secondary: AppColors.accent,
        surface: Colors.white,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: Colors.white,
      textTheme: textTheme.copyWith(
        displayLarge: headlineFont.displayLarge?.copyWith(fontWeight: FontWeight.w600),
        displayMedium: headlineFont.displayMedium?.copyWith(fontWeight: FontWeight.w500),
        displaySmall: headlineFont.displaySmall?.copyWith(fontWeight: FontWeight.w500),
        headlineLarge: headlineFont.headlineLarge?.copyWith(fontWeight: FontWeight.w600),
        headlineMedium: headlineFont.headlineMedium?.copyWith(fontWeight: FontWeight.w600),
        headlineSmall: headlineFont.headlineSmall?.copyWith(fontWeight: FontWeight.w600),
        titleLarge: headlineFont.titleLarge?.copyWith(fontWeight: FontWeight.w600),
        titleMedium: headlineFont.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        titleSmall: headlineFont.titleSmall?.copyWith(fontWeight: FontWeight.w500),
        labelLarge: headlineFont.labelLarge?.copyWith(fontWeight: FontWeight.w500),
        labelMedium: headlineFont.labelMedium?.copyWith(fontWeight: FontWeight.w500),
        labelSmall: headlineFont.labelSmall?.copyWith(fontWeight: FontWeight.w500),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        foregroundColor: Color(0xFF1A1A1A),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.accent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFD9D9D9)),
        ),
      ),
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  static ThemeData dark() {
    final textTheme = GoogleFonts.robotoTextTheme(
      ThemeData.dark().textTheme,
    );
    final headlineFont = GoogleFonts.robotoFlexTextTheme(
      ThemeData.dark().textTheme,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primaryLight,
        secondary: AppColors.accent,
        brightness: Brightness.dark,
      ),
      textTheme: textTheme.copyWith(
        displayLarge: headlineFont.displayLarge?.copyWith(fontWeight: FontWeight.w600),
        displayMedium: headlineFont.displayMedium?.copyWith(fontWeight: FontWeight.w500),
        headlineLarge: headlineFont.headlineLarge?.copyWith(fontWeight: FontWeight.w600),
        headlineMedium: headlineFont.headlineMedium?.copyWith(fontWeight: FontWeight.w600),
        headlineSmall: headlineFont.headlineSmall?.copyWith(fontWeight: FontWeight.w600),
        titleLarge: headlineFont.titleLarge?.copyWith(fontWeight: FontWeight.w600),
        titleMedium: headlineFont.titleMedium?.copyWith(fontWeight: FontWeight.w600),
      ),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.accent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 0,
        ),
      ),
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
