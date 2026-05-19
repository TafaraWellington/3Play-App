import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFFFF3366);
  static const Color primaryHover = Color(0xFFE62E5C);
  static const Color secondary = Color(0xFF7B2CBF);
  static const Color background = Color(0xFF050505);
  static const Color surface = Color(0xFF121212);
  static const Color surfaceLight = Color(0xFF1E1E1E);
  static const Color foreground = Color(0xFFF3F4F6);
  static const Color muted = Color(0xFF9CA3AF);
  static const Color accent = Color(0xFFF59E0B);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
