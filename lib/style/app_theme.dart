import 'package:flutter/material.dart';

class AppTheme {
  // Primary Colors
  static const primary = Color(0xFF6366F1); // Indigo
  static const primaryDark = Color(0xFF4F46E5);
  static const secondary = Color(0xFF9333EA); // Purple

  // Background
  static const background = Color(0xFFF9FAFB);
  static const surface = Color(0xFFFFFFFF);
  static const borderColor = Color.fromARGB(255, 220, 219, 219);
  static const focusBorderColor = Color.fromARGB(255, 150, 151, 212);
  static const indigoshade700 = Color.fromARGB(255, 48, 63, 159);

  static final gradientButton = const LinearGradient(
    begin: Alignment(1.0, 0.0),
    end: Alignment(-1.0, 0.0),
    colors: [
      /* Color.fromRGBO(120, 25, 144, 0.8),
      Color.fromRGBO(43, 108, 246, 0.8), */
      secondary,
      primary,
    ],
    stops: [-0.065, 0.9983],
  );

  // Text
  static const textPrimary = Color(0xFF111827);
  static const textSecondary = Color(0xFF6B7280);

  // Category Colors
  static const categoryDevelopment = Color(0xFF3B82F6);
  static const categoryDesign = Color(0xFF9333EA);
  static const categoryBusiness = Color(0xFF10B981);
  static const categoryMarketing = Color(0xFFF59E0B);

  // Status
  static const success = Color(0xFF10B981);
  static const error = Color(0xFFEF4444);
  static const warning = Color(0xFFF59E0B);
}
