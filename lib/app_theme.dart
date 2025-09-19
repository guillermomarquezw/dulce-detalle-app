// lib/app_theme.dart

import 'package:flutter/material.dart';

class AppTheme {
  static const Color oroRosa = Color(0xFFC09891);
  static const Color marronSaten = Color(0xFF8B5E34);
  static const Color carbonSuave = Color(0xFF4E423D);
  static const Color grisPardo = Color(0xFFA39A96);
  static const Color fondoCrema = Color(0xFFF8F4F2);

  static final ThemeData theme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: fondoCrema,
    appBarTheme: const AppBarTheme(
      backgroundColor: oroRosa,
      foregroundColor: Colors.white,
      elevation: 4,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: oroRosa,
      foregroundColor: Colors.white,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: carbonSuave),
      bodyMedium: TextStyle(color: carbonSuave),
      titleMedium: TextStyle(color: grisPardo),
      titleSmall: TextStyle(color: grisPardo),
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: oroRosa,
      primary: oroRosa,
      secondary: marronSaten,
      surface: fondoCrema, // Usamos surface en lugar del obsoleto background
    ),
  );
}