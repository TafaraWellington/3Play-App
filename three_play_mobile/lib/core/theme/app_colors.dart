import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFFFF4B6B);
  static const Color primaryHover = Color(0xFFE63E5B);
  static const Color secondary = Color(0xFF7B2CBF);
  static const Color background = Color(0xFFF9FAFB);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceLight = Color(0xFFF3F4F6);
  static const Color foreground = Color(0xFF111827);
  static const Color muted = Color(0xFF6B7280);
  static const Color accent = Color(0xFFF59E0B);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, Color(0xFFDE5C6A)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
