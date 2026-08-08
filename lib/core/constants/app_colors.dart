import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  static const Color primaryPurple = Color(0xFF7B3FE4);
  static const Color deepPurple = Color(0xFF4A1FA0);
  static const Color lightPurple = Color(0xFFB9A3EA);
  static const Color cardBackground = Color(0xFFF7F5FC);
  static const Color inputBorder = Color(0xFF8E5CE8);
  static const Color textDark = Color(0xFF2E1A47);
  static const Color textMuted = Color(0xFF9E92B5);
  static const Color white = Color(0xFFFFFFFF);
  static const Color red = Color(0xFFE74C3C);
  static const Color error = Color(0xFFE74C3C);
  static const Color lightGrey = Color(0xFFF0F0F0);
  static const Color grey = Color(0xFFB0B0B0);
  static const Color black = Color(0xFF000000);

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primaryPurple, deepPurple],
  );

  static const LinearGradient buttonGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [primaryPurple, deepPurple],
  );
}
