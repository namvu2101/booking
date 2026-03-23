import 'package:flutter/material.dart';

class AppColors {
  final Color primary;
  final Color secondary;
  final Color background;
  final Color border;
  final Color text;
  final Color error;

  const AppColors({
    required this.primary,
    required this.secondary,
    required this.background,
    required this.border,
    required this.text,
    required this.error,
  });

  /// Light theme colors
  factory AppColors.light() {
    return const AppColors(
      primary: Color(0xFF2563EB),
      secondary: Color(0xFFFACC15),
      background: Colors.white,
      border: Color(0xFFE5E7EB),
      text: Color(0xFF111827),
      error: Color(0xFFDC2626),
    );
  }

  /// Dark theme colors
  factory AppColors.dark() {
    return const AppColors(
      primary: Color(0xFF60A5FA),
      secondary: Color(0xFFFDE047),
      background: Color(0xFF111827),
      border: Color(0xFF374151),
      text: Color(0xFFF9FAFB),
      error: Color(0xFFF87171),
    );
  }

  /// Lấy color theo theme hiện tại
  static AppColors of(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return brightness == Brightness.dark ? AppColors.dark() : AppColors.light();
  }
}
