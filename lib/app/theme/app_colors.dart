import 'package:flutter/material.dart';

abstract final class AppColors {
  // Brand
  static const primary = Color(0xFF55C8DE);
  static const primaryDark = Color(0xFF25AFC9);
  static const secondary = Color(0xFFE95A9C);
  static const accent = Color(0xFFFF8728);

  // Light theme
  static const lightBackground = Color(0xFFFFFFFF);
  static const lightSurface = Color(0xFFF4F5F7);
  static const lightSurfaceVariant = Color(0xFFEAEBEF);

  // Dark theme
  static const darkBackground = Color(0xFF15171C);
  static const darkSurface = Color(0xFF20232A);
  static const darkSurfaceVariant = Color(0xFF2B2F38);

  // Text
  static const textPrimary = Color(0xFF202127);
  static const textSecondary = Color(0xFF777982);
  static const textLight = Color(0xFFFFFFFF);

  // Borders and states
  static const outline = Color(0xFFE4E5E9);
  static const success = Color(0xFF2EAD75);
  static const warning = Color(0xFFF5A623);
  static const error = Color(0xFFD94B4B);

  // Rewards tiers
  static const silver = Color(0xFFBFC5CE);
  static const gold = Color(0xFFF4CC62);
  static const platinum = Color(0xFF76D4E8);
}
