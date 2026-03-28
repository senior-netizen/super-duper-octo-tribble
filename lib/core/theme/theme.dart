import 'package:flutter/material.dart';

import '../models/company_config.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData build(CompanyConfig config) {
    final Color primary = _parseHexColor(config.primaryHex);
    final Color background = _parseHexColor(config.backgroundHex);

    final TextTheme textTheme = const TextTheme(
      displayLarge: TextStyle(fontSize: 48, fontWeight: FontWeight.w700, height: 1.05),
      displayMedium: TextStyle(fontSize: 34, fontWeight: FontWeight.w700, height: 1.1),
      headlineLarge: TextStyle(fontSize: 28, fontWeight: FontWeight.w600, height: 1.15),
      titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, height: 1.2),
      bodyLarge: TextStyle(fontSize: 17, fontWeight: FontWeight.w500, height: 1.3),
      bodyMedium: TextStyle(fontSize: 15, fontWeight: FontWeight.w400, height: 1.35),
      labelLarge: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, height: 1.1),
    );

    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.light,
      primary: primary,
      surface: background,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      textTheme: textTheme.apply(
        bodyColor: Colors.black,
        displayColor: Colors.black,
      ),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: false,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.black.withValues(alpha: 0.03),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      ),
    );
  }

  static Color _parseHexColor(String hex) {
    final String sanitized = hex.replaceFirst('#', '');
    if (sanitized.length == 6) {
      return Color(int.parse('FF$sanitized', radix: 16));
    }
    return Color(int.parse(sanitized, radix: 16));
  }
}
