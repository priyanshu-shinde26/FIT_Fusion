import 'package:flutter/material.dart';

class AppColors {
  // Creative Berry & Sunset Palette (No Green, No Blue)
  static const Color primary = Color(0xFFE91E63); // Vibrant Pink / Magenta
  static const Color primaryVariant = Color(0xFFC2185B);
  static const Color secondary = Color(0xFFFF9100); // Vivid Orange
  static const Color secondaryVariant = Color(0xFFFF6D00);
  static const Color accent = Color(0xFFFFEA00); // Bright Yellow / Gold
  
  // Backgrounds (Light & Warm)
  static const Color background = Color(0xFFFFF6F5); // Soft Peach / Off-white
  static const Color backgroundDark = Color(0xFF2C1E26); // Warm Plum/Dark Burgundy instead of pure black
  
  // Surfaces (Cards, Dialogs)
  static const Color surface = Colors.white;
  static const Color surfaceDark = Color(0xFF3E2B36); // Soft warm dark surface
  static const Color surfaceVariant = Color(0xFFFCE4EC); // Very light pink
  static const Color surfaceVariantDark = Color(0xFF4A3441);
  
  // Error
  static const Color error = Color(0xFFD32F2F);
  
  // Text
  static const Color textPrimary = Color(0xFF3E2723); // Dark warm brown instead of stark black
  static const Color textSecondary = Color(0xFF8D6E63);
  static const Color textPrimaryDark = Color(0xFFFFF0F5);
  static const Color textSecondaryDark = Color(0xFFD7CCC8);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFE91E63), Color(0xFFFF9100)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient sunsetGradient = LinearGradient(
    colors: [Color(0xFFFF9100), Color(0xFFFFEA00)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient darkCardGradient = LinearGradient(
    colors: [Color(0xFF3E2B36), Color(0xFF2C1E26)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
