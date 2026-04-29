import 'package:flutter/material.dart';

class MizanColors extends ThemeExtension<MizanColors> {
  final Color primary;
  final Color secondary;
  final Color accent;
  final Color background;
  final Color surface;
  final Color onPrimary;
  final Color onSurface;
  final Color error;
  final Color success;

  const MizanColors({
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.background,
    required this.surface,
    required this.onPrimary,
    required this.onSurface,
    required this.error,
    required this.success,
  });

  @override
  ThemeExtension<MizanColors> copyWith({
    Color? primary,
    Color? secondary,
    Color? accent,
    Color? background,
    Color? surface,
    Color? onPrimary,
    Color? onSurface,
    Color? error,
    Color? success,
  }) {
    return MizanColors(
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      accent: accent ?? this.accent,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      onPrimary: onPrimary ?? this.onPrimary,
      onSurface: onSurface ?? this.onSurface,
      error: error ?? this.error,
      success: success ?? this.success,
    );
  }

  @override
  ThemeExtension<MizanColors> lerp(ThemeExtension<MizanColors>? other, double t) {
    if (other is! MizanColors) return this;
    return MizanColors(
      primary: Color.lerp(primary, other.primary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      error: Color.lerp(error, other.error, t)!,
      success: Color.lerp(success, other.success, t)!,
    );
  }

  static MizanColors of(BuildContext context) {
    final extension = Theme.of(context).extension<MizanColors>();
    if (extension == null) {
      // Fallback للألوان الفاتحة لو الثيم مش محمل
      return  MizanColors.light();
    }
    return extension;
  }

  // ثيم افتراضي فاتح
   MizanColors.light()
      : primary = Color(0xFF708871),
        secondary = Color(0xFFBEC6A0),
        accent = Color(0xFF606676),
        background = Color(0xFFFEF3E2),
        surface = Colors.white,
        onPrimary = Colors.white,
        onSurface = Color(0xFF606676),
        error = Colors.red,
        success = Color(0xFF4CAF50);

  // ثيم افتراضي داكن
   MizanColors.dark()
      : primary = Color(0xFFA27B5C),
        secondary = Color(0xFF3F4E4F),
        accent = Color(0xFFDCD7C9),
        background = Color(0xFF1C1C1C),
        surface = Color(0xFF2C3639),
        onPrimary = Colors.white,
        onSurface = Color(0xFFDCD7C9),
        error = Color(0xFFEF5350),
        success = Color(0xFF66BB6A);
}