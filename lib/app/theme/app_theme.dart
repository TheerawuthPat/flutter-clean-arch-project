import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData light([ColorScheme? scheme]) => ThemeData(
    useMaterial3: true,
    colorScheme: scheme ?? ColorScheme.fromSeed(seedColor: const Color(0xFF6750A4))
  );

    static ThemeData dark([ColorScheme? scheme]) => ThemeData(
        useMaterial3: true,
        colorScheme: scheme ?? ColorScheme.fromSeed(
          seedColor: const Color(0xFF6750A4),
          brightness: Brightness.dark,
        ),
        brightness: Brightness.dark,
      );
}