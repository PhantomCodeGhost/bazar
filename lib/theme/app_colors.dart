import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static bool isLightMode = false;

  // Core backgrounds
  static Color get bg => isLightMode ? const Color(0xFFF5F5F5) : const Color(0xFF090909);
  static Color get pageBg => isLightMode ? const Color(0xFFEEEEEE) : const Color(0xFF0D0F0E);
  static Color get card => isLightMode ? const Color(0xFFFFFFFF) : const Color(0xFF121212);
  static Color get cardHi => isLightMode ? const Color(0xFFF0F0F0) : const Color(0xFF1C1C1C);
  static Color get border => isLightMode ? const Color(0xFFD6D6D6) : const Color(0xFF242424);

  // Accent colors (same in both themes)
  static const Color green = Color(0xFF00C853);
  static const Color teal = Color(0xFF00BFA5);
  static const Color amber = Color(0xFFFFB300);
  static const Color red = Color(0xFFFF1744);

  // Text colors
  static Color get white => isLightMode ? const Color(0xFF1A1A1A) : const Color(0xFFFFFFFF);
  static Color get grey => isLightMode ? const Color(0xFF616161) : const Color(0xFF9E9E9E);
  static Color get greyDim => isLightMode ? const Color(0xFF9E9E9E) : const Color(0xFF424242);

  // SnackBar specific — always readable regardless of theme
  static Color get snackBg => isLightMode ? const Color(0xFF323232) : const Color(0xFF1E1E1E);
  static Color get snackText => const Color(0xFFFFFFFF); // always white text on dark snack

  // Opacity helpers
  static Color greenAlpha(double opacity) => green.withAlpha((opacity * 255).round());
  static Color tealAlpha(double opacity) => teal.withAlpha((opacity * 255).round());
  static Color amberAlpha(double opacity) => amber.withAlpha((opacity * 255).round());
  static Color redAlpha(double opacity) => red.withAlpha((opacity * 255).round());
}
