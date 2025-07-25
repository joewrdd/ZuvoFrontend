import 'package:flutter/material.dart';

class ConstantColors {
  // App Theme Colors
  static const Color primary = Color(0xFF89C7EB);
  static const LinearGradient secondary = LinearGradient(
    colors: [Color(0xFFFF69B4), Color(0xFF0CC0DF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const Color thirdly = Color(0xFFA6A6A6);
  static const Color fourthDark = Color(0xFF1A1D23);
  static const Color fourthLight = Color(0xFFEDEDED);
  static const Color accent = Color(0xFF555555);
  static const Color primaryGrey = Color.fromARGB(255, 76, 76, 80);

  // Text Colors
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF6C757D);
  static const Color textWhite = Colors.white;

  // Background Colors
  static const Color light = Color(0xFFF6F6F6);
  static const Color dark = Color(0xFF101215);
  static const Color dark1 = Color.fromARGB(255, 6, 7, 14);
  static const Color primaryBackground = Color(0xFFF3F5FF);

  // Background Container Colors
  static const Color lightContainer = Color(0xFFF6F6F6);
  static Color darkContainer = ConstantColors.white.withValues(alpha: 0.1);

  // Button Colors
  static const Color buttonPrimary = Color(0xFF293239);
  static const Color buttonSecondary = Color(0xFFD2E5E9);
  static const Color buttonDisabled = Color(0xFFC4C4C4);

  // Border Colors
  static const Color borderPrimary = Color(0xFFD9D9D9);
  static const Color borderSecondary = Color(0xFFE6E6E6);

  // Error & Validation Colors
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF32CD32);
  static const Color warning = Color(0xFFF57C00);

  // Neutral Shades
  static const Color darkBlack = Color(0xFF080A12);
  static const Color black = Color(0xFF232323);
  static const Color darkerGrey = Color(0xFF4F4F4F);
  static const Color darkGrey = Color(0xFF939393);
  static const Color grey = Color(0xFFE0E0E0);
  static const Color softGrey = Color(0xFFF4F4F4);
  static const Color lightGrey = Color(0xFFF9F9F9);
  static const Color white = Color(0xFFFFFFFF);
}
