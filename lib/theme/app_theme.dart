// lib/theme/app_theme.dart (fixed version - removed non-existent constants)

import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF4A47FF);
  static const Color primaryColorDark = Color(0xFF3A37E0);
  static const Color accentColor = Color(0xFFFF6B6B);
  static const Color successColor = Color(0xFF4CAF50);
  static const Color warningColor = Color(0xFFFFC107);

  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color backgroundDark = Color(0xFF0A0A0F);

  static const Color surfaceLight = Color(0xFFF8F9FF);
  static const Color surfaceLightVariant = Color(0xFFF0F2FF);
  static const Color surfaceDark = Color(0xFF1A1A24);
  static const Color surfaceDarkVariant = Color(0xFF2A2A36);

  static const Color textPrimaryLight = Color(0xFF1A1A2E);
  static const Color textPrimaryDark = Color(0xFFF0F2FF);
  static const Color textSecondaryLight = Color(0xFF666680);
  static const Color textSecondaryDark = Color(0xFFA0A2B3);
  static const Color textTertiaryLight = Color(0xFF8C8CA1);
  static const Color textTertiaryDark = Color(0xFF707084);

  static const Color borderLight = Color(0xFFE0E2FF);
  static const Color borderDark = Color(0xFF303044);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF4A47FF), Color(0xFF6A67FF)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFFFF6B6B), Color(0xFFFF8E8E)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const List<BoxShadow> cardShadowLight = [
    BoxShadow(
      color: Color.fromRGBO(74, 71, 255, 0.1),
      blurRadius: 20,
      offset: Offset(0, 4),
      spreadRadius: 0,
    ),
  ];

  static const List<BoxShadow> cardShadowDark = [
    BoxShadow(
      color: Color.fromRGBO(0, 0, 0, 0.25),
      blurRadius: 20,
      offset: Offset(0, 8),
      spreadRadius: 0,
    ),
  ];

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: primaryColor,
    scaffoldBackgroundColor: backgroundLight,
    colorScheme: const ColorScheme.light(
      primary: primaryColor,
      secondary: accentColor,
      surface: surfaceLight,
      background: backgroundLight,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: textPrimaryLight,
      onBackground: textPrimaryLight,
      error: accentColor,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: textPrimaryLight,
      elevation: 0,
      centerTitle: false,
      scrolledUnderElevation: 0,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: 64, fontWeight: FontWeight.w800, color: textPrimaryLight, height: 1.1),
      displayMedium: TextStyle(fontSize: 48, fontWeight: FontWeight.w700, color: textPrimaryLight, height: 1.2),
      headlineLarge: TextStyle(fontSize: 36, fontWeight: FontWeight.w700, color: textPrimaryLight, height: 1.3),
      headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w600, color: textPrimaryLight, height: 1.4),
      titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: textPrimaryLight, height: 1.4),
      titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: textPrimaryLight, height: 1.4),
      bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: textPrimaryLight, height: 1.6),
      bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: textSecondaryLight, height: 1.6),
      labelLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white, height: 1.2),
      labelMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: textPrimaryLight, height: 1.2),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        elevation: 0,
        shadowColor: Colors.transparent,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: borderLight, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
cardTheme: CardThemeData(
  color: surfaceLight,
  elevation: 0,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
    side: const BorderSide(color: borderLight, width: 1),
  ),
),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceLightVariant,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: borderLight),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: borderLight),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryColor, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      hintStyle: const TextStyle(color: textTertiaryLight, fontSize: 16),
    ),
    dividerTheme: const DividerThemeData(color: borderLight, thickness: 1, space: 0),
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: primaryColor,
    scaffoldBackgroundColor: backgroundDark,
    colorScheme: const ColorScheme.dark(
      primary: primaryColor,
      secondary: accentColor,
      surface: surfaceDark,
      background: backgroundDark,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: textPrimaryDark,
      onBackground: textPrimaryDark,
      error: accentColor,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: textPrimaryDark,
      elevation: 0,
      centerTitle: false,
      scrolledUnderElevation: 0,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: 64, fontWeight: FontWeight.w800, color: textPrimaryDark, height: 1.1),
      displayMedium: TextStyle(fontSize: 48, fontWeight: FontWeight.w700, color: textPrimaryDark, height: 1.2),
      headlineLarge: TextStyle(fontSize: 36, fontWeight: FontWeight.w700, color: textPrimaryDark, height: 1.3),
      headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w600, color: textPrimaryDark, height: 1.4),
      titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: textPrimaryDark, height: 1.4),
      titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: textPrimaryDark, height: 1.4),
      bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: textPrimaryDark, height: 1.6),
      bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: textSecondaryDark, height: 1.6),
      labelLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white, height: 1.2),
      labelMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: textPrimaryDark, height: 1.2),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        elevation: 0,
        shadowColor: Colors.transparent,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: borderDark, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
cardTheme: CardThemeData(
  color: surfaceDark,
  elevation: 0,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
    side: const BorderSide(color: borderDark, width: 1),
  ),
),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceDarkVariant,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: borderDark),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: borderDark),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryColor, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      hintStyle: const TextStyle(color: textTertiaryDark, fontSize: 16),
    ),
    dividerTheme: const DividerThemeData(color: borderDark, thickness: 1, space: 0),
  );

  static BoxDecoration cardDecoration(bool isDark) {
    return BoxDecoration(
      color: isDark ? surfaceDark : surfaceLight,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(
        color: isDark ? borderDark : borderLight,
        width: 1,
      ),
      boxShadow: isDark ? cardShadowDark : cardShadowLight,
    );
  }

  static BoxDecoration gradientCardDecoration() {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      gradient: const LinearGradient(
        colors: [Color(0xFF4A47FF), Color(0xFF6A67FF)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      boxShadow: cardShadowLight,
    );
  }
}