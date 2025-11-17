import 'dart:ui';

class AppColors {
  // BattleTech AlphaStrike Theme Colors
  // Primary - Military Dark Grays
  static Color primaryDark = const Color(0xFF1A1F25); // Deep space gray
  static Color primaryMedium = const Color(0xFF2C3440); // Mech hull gray
  static Color primaryLight = const Color(0xFF3D4756); // Cockpit panel gray

  // Accent - Warning/Alert Colors
  static Color accentOrange = const Color(0xFFFF6B35); // Heat warning orange
  static Color accentRed = const Color(0xFFD32F2F); // Critical damage red
  static Color accentYellow = const Color(0xFFFFB300); // Targeting yellow

  // Tech Colors
  static Color techBlue = const Color(0xFF00B4D8); // HUD blue
  static Color techCyan = const Color(0xFF0096C7); // Sensor cyan
  static Color techGreen = const Color(0xFF2A9D8F); // System ready green

  // Neutral Colors
  static Color black = const Color(0xFF000000);
  static Color white = const Color(0xFFFFFFFF);
  static Color lightGray = const Color(0xFFB8BEC5); // Text on dark
  static Color mediumGray = const Color(0xFF6B7280); // Disabled elements
  static Color darkGray = const Color(0xFF374151); // Card backgrounds

  // Functional Colors
  static Color backgroundDark = const Color(0xFF0D1117); // App background
  static Color cardBackground = const Color(0xFF1F2937); // Card surface
  static Color transparentOverlay =
      const Color.fromARGB(200, 28, 35, 43); // Modals

  // Legacy support (mapped to new theme)
  static Color primaryColor = white;
  static Color red = accentRed;
  static Color transparentColor = transparentOverlay;
  static Color blue = techBlue;
  static Color darkblue = techCyan;
  static Color dark = primaryDark;
  static Color purple = primaryMedium;
  static Color smoke = primaryLight;
  static Color gray = mediumGray;
  static Color silver = lightGray;
  static Color cloud = lightGray;
  static Color swoke = cardBackground;
  static Color yellow = accentYellow;
}
