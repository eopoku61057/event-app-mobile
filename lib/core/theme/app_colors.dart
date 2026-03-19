import 'package:flutter/material.dart';

abstract final class AppColors {
  // Primary - Gold/Amber (inspired by Ghana's gold)
  static const Color primary = Color(0xFFD4A017);
  static const Color primaryLight = Color(0xFFFFD54F);
  static const Color primaryDark = Color(0xFFC49000);

  // Secondary - Deep Green (Ghana flag)
  static const Color secondary = Color(0xFF006B3F);
  static const Color secondaryLight = Color(0xFF4E9A6D);
  static const Color secondaryDark = Color(0xFF004D2C);

  // Accent - Red (Ghana flag)
  static const Color accent = Color(0xFFCE1126);
  static const Color accentLight = Color(0xFFFF5252);

  // Neutrals
  static const Color black = Color(0xFF1A1A2E);
  static const Color darkGrey = Color(0xFF2D2D44);
  static const Color grey = Color(0xFF6B7280);
  static const Color lightGrey = Color(0xFFF3F4F6);
  static const Color white = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFFAFAFA);

  // Surfaces - Light
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color backgroundLight = Color(0xFFF8F9FA);
  static const Color cardLight = Color(0xFFFFFFFF);

  // Surfaces - Dark
  static const Color surfaceDark = Color(0xFF1E1E2E);
  static const Color backgroundDark = Color(0xFF141422);
  static const Color cardDark = Color(0xFF262640);

  // Semantic
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient ghanaGradient = LinearGradient(
    colors: [accent, primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
