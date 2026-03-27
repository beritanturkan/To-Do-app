import 'package:flutter/material.dart';

class AppTheme {
  static const Color bg = Color(0xFF0F0F14);
  static const Color surface = Color(0xFF1A1A24);
  static const Color surfaceLight = Color(0xFF232333);
  static const Color accent = Color(0xFFE8C547);
  static const Color accentSoft = Color(0x33E8C547);
  static const Color textPrimary = Color(0xFFF0EDE8);
  static const Color textSecondary = Color(0xFF8A8799);
  static const Color lowPriority = Color(0xFF4ECDC4);
  static const Color mediumPriority = Color(0xFFE8C547);
  static const Color highPriority = Color(0xFFFF6B6B);

  static ThemeData get theme => ThemeData(
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          surface: surface,
          primary: accent,
        ),
        fontFamily: 'SF Pro Display',
        useMaterial3: true,
      );
}
