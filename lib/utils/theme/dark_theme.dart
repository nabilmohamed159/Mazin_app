import 'package:flutter/material.dart';
import 'mizan_colors.dart';

class DarkTheme {
  static final ThemeData data = ThemeData(
    brightness: Brightness.dark,
    primaryColor: const Color(0xFFA27B5C),
    scaffoldBackgroundColor: const Color(0xFF1C1C1C),
    fontFamily: 'ReadexPro',
    useMaterial3: true,
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFFA27B5C),
      secondary: Color(0xFF3F4E4F),
      surface: Color(0xFF2C3639),
      onPrimary: Colors.white,
      onSurface: Color(0xFFDCD7C9),
      error: Color(0xFFEF5350),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF2C3639),
      foregroundColor: Color(0xFFDCD7C9),
      elevation: 0,
      centerTitle: true,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFFDCD7C9)),
      displayMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: Color(0xFFDCD7C9)),
      bodyLarge: TextStyle(fontSize: 16, color: Color(0xFFDCD7C9)),
      bodyMedium: TextStyle(fontSize: 14, color: Color(0xFFDCD7C9)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF2C3639),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF3F4E4F))),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF3F4E4F))),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFA27B5C), width: 2)),
      errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFEF5350))),
      labelStyle: const TextStyle(color: Color(0xFFDCD7C9)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFA27B5C),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
    cardTheme: CardThemeData(  // ✅ CardThemeData
      color: const Color(0xFF2C3639),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    extensions: <ThemeExtension<dynamic>>[  // ✅ حذف const
       MizanColors.dark(),
    ],
  );
}