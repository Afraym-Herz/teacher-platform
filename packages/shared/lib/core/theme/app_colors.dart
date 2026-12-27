import 'package:flutter/material.dart';

/// Centralized color tokens. Never hardcode hex values in feature widgets.
abstract final class AppColors {
  static const Color primary = Color(0xFF0F6942);
  static const Color primaryDark = Color(0xFF0B4F32);
  static const Color primaryLight = Color(0xFF28A770);
  static const Color secondary = Color(0xFF0F766E);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF1E2125);
  static const Color transparent = Colors.transparent;
  static const Color backgroundLight = Color(0xFFF6F8FA);
  static const Color backgroundDark = Color(0xFF10161D);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E2833);
  static const Color textPrimaryLight = Color(0xFF0B1C30);
  static const Color textSecondaryLight = Color(0xFF585D65);
  static const Color textPrimaryDark = Color(0xFFEAF1FF);
  static const Color textSecondaryDark = Color(0xFFBDC9C6);
  static const Color borderLight = Color(0xFFD9E2E8);
  static const Color borderDark = Color(0xFF2C3A47);
  static const Color success = Color(0xFF15803D);
  static const Color error = Color(0xFFBA1A1A);
  static const Color warning = Color(0xFFB45309);
  static const Color info = Color(0xFF2563EB);
  static const Color scrim = Color(0x8C000000);
}

