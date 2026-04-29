import 'package:flutter/material.dart';
import 'mizan_colors.dart';

class LightTheme {
  static final ThemeData data = ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color(0xFF708871),
    scaffoldBackgroundColor: const Color(0xFFFEF3E2),
    fontFamily: 'ReadexPro',
    useMaterial3: true,
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF708871),
      secondary: Color(0xFFBEC6A0),
      surface: Colors.white,
      onPrimary: Colors.white,
      onSurface: Color(0xFF606676),
      error: Colors.red,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF708871),
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF606676)),
      displayMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: Color(0xFF606676)),
      bodyLarge: TextStyle(fontSize: 16, color: Color(0xFF606676)),
      bodyMedium: TextStyle(fontSize: 14, color: Color(0xFF606676)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFBEC6A0))),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFBEC6A0))),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF708871), width: 2)),
      errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.red)),
      labelStyle: const TextStyle(color: Color(0xFF606676)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF708871),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
    cardTheme: CardThemeData(  // ✅ CardThemeData بدل CardTheme
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    extensions: <ThemeExtension<dynamic>>[  // ✅ حذف const من هنا
       MizanColors.light(),
    ],
  );
}