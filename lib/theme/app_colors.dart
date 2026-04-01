import 'package:flutter/material.dart';

/// Central palette for the app. Add or adjust tokens here only.
abstract final class AppColors {
  AppColors._();

  static const Color seed = Color(0xFF1D4ED8);
  static const Color scaffoldBackground = Color(0xFFF6F7FB);

  static const Color bottomNavBar = Color(0xFFFFFFFF);
  static const Color bottomNavShadow = Color(0x33000000);
  static const Color bottomNavIconInactive = Color(0xFF9AA3AF);
  static const Color bottomNavIconActive = Color(0xFF1D4ED8);
  static const Color bottomNavActivePill = Color(0xFFEFF6FF);

  // Home
  static const Color homeTextPrimary = Color(0xFF111827);
  static const Color homeTextSecondary = Color(0xFF6B7280);

  // Shared coded UI (from ssss.svg)
  static const Color ssssBackground = Color(0xFFE2E8F0);
  static const Color ssssCard = Color(0xFFFFFFFF);
  static const Color ssssTextPrimary = Color(0xFF334155);
  static const Color ssssTextSecondary = Color(0xFF64748B);
  static const Color ssssSuccess = Color(0xFF10B981);
}
