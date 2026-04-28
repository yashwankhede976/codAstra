import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF0B6E4F),
      brightness: Brightness.light,
    ).copyWith(
      primary: const Color(0xFF0B6E4F),
      secondary: const Color(0xFF1C8D5F),
      tertiary: const Color(0xFFF4A300),
      surface: const Color(0xFFF7FAF8),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: const Color(0xFFF2F7F4),
      appBarTheme: const AppBarTheme(centerTitle: false),
      cardTheme: const CardThemeData(
        elevation: 1,
        margin: EdgeInsets.symmetric(vertical: 8, horizontal: 0),
      ),
    );
  }
}
