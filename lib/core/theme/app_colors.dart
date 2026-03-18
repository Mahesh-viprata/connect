import 'package:flutter/material.dart';

class AppColors {
  // Primary-Cool Colors (Ocean & Ice)
  static const Color primary = Color(0xFF3B82F6); // Vibrant Blue
  static const Color primaryDark = Color(0xFF1D4ED8);
  static const Color primaryLight = Color(0xFF93C5FD);

  // Gradient Colors (Cool Spectrum)
  static const Color coolTeal = Color(0xFF2DD4BF);
  static const Color coolBlue = Color(0xFF60A5FA);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [coolBlue, coolTeal],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Secondary Colors
  static const Color secondary = Color(0xFF0EA5E9); // Sky Blue
  static const Color accent = Color(0xFF6366F1); // Indigo touch

  // Neutral Colors (Premium Light - Ice & Slate)
  static const Color backgroundLight = Color(
    0xFFF8FAFC,
  ); // Very light cool gray
  static const Color surfaceLight = Color(0xFFFFFFFF); // Pure white
  static const Color textPrimaryLight = Color(0xFF0F172A); // Midnight slate
  static const Color textSecondaryLight = Color(0xFF64748B); // Cool slate gray

  // Dark Fallbacks (Still needed for some UI contrast)
  static const Color backgroundDark = Color(0xFF0F172A);
  static const Color surfaceDark = Color(0xFF1E293B);
  static const Color textPrimaryDark = Color(0xFFF8FAFC);
  static const Color textSecondaryDark = Color(0xFF94A3B8);

  // UI Colors
  static const Color border = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFF1F5F9);

  // Status Colors
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF0EA5E9);

  // Surface Overlays (Light Mode)
  static const Color cardOutlineLight = Color(0xFFE2E8F0);
  static const Color glassBorderLight = Color(0x333B82F6);
}
