import 'package:flutter/material.dart';

class AppColors {
  // Primary brand colors - softer, friendlier palette
  static const Color primary = Color(0xFF6366F1); // Soft indigo
  static const Color primaryLight = Color(0xFF818CF8); // Light indigo
  static const Color primaryDark = Color(0xFF4F46E5); // Darker indigo

  // Secondary colors - warmer, friendlier palette
  static const Color secondary = Color(0xFF10B981); // Emerald green
  static const Color secondaryLight = Color(0xFF34D399); // Light emerald
  static const Color secondaryDark = Color(0xFF059669); // Darker emerald

  // Background colors - softer, warmer tones
  static const Color background = Color(0xFFF9FAFB); // Softer background
  static const Color surface = Colors.white;
  static const Color cardBackground = Color(0xFFF1F5F9);

  // Text colors - improved readability
  static const Color textPrimary = Color(0xFF1F2937); // Darker for better contrast
  static const Color textSecondary = Color(0xFF6B7280); // Softer gray
  static const Color textLight = Color(0xFF9CA3AF); // Light gray

  // Status colors - more vibrant and friendly
  static const Color success = Color(0xFF10B981); // Emerald green
  static const Color warning = Color(0xFFF59E0B); // Amber
  static const Color error = Color(0xFFEF4444); // Red
  static const Color info = Color(0xFF3B82F6); // Blue

  // New friendly accent colors
  static const Color accentWarm = Color(0xFFF97316); // Orange
  static const Color accentCool = Color(0xFF0EA5E9); // Sky blue
  static const Color accentSoft = Color(0xFFA78BFA); // Lavender

  // Gradients - softer, more approachable
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [secondary, secondaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Colors.white, Color(0xFFF8FAFC)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Character colors - friendlier theme
  static const Color heroPrimary = Color(0xFF6366F1); // Indigo
  static const Color heroSecondary = Color(0xFF818CF8); // Light indigo
  static const Color heroAccent = Color(0xFF10B981); // Emerald
  static const Color heroGlow = Color(0xFFA78BFA); // Lavender
  static const Color heroNeon = Color(0xFF0EA5E9); // Sky blue

  // Friendly gradients
  static const LinearGradient friendlyGradient = LinearGradient(
    colors: [Color(0xFF6366F1), Color(0xFF818CF8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient warmGradient = LinearGradient(
    colors: [Color(0xFFF97316), Color(0xFFF59E0B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient coolGradient = LinearGradient(
    colors: [Color(0xFF0EA5E9), Color(0xFF3B82F6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}