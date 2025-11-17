import 'package:flutter/material.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';

class BattleTechTheme {
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    primaryColor: AppColors.techBlue,
    colorScheme: ColorScheme.dark(
      primary: AppColors.techBlue,
      secondary: AppColors.accentOrange,
      surface: AppColors.cardBackground,
      error: AppColors.accentRed,
      onPrimary: AppColors.black,
      onSecondary: AppColors.black,
      onSurface: AppColors.lightGray,
      onError: AppColors.white,
    ),

    // AppBar Theme
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.primaryMedium,
      foregroundColor: AppColors.lightGray,
      elevation: 4,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: AppColors.techBlue,
        fontSize: 24,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
        fontFamily: 'monospace',
      ),
    ),

    // Card Theme
    cardTheme: CardThemeData(
      color: AppColors.cardBackground,
      elevation: 4,
      shadowColor: AppColors.black.withOpacity(0.5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(
          color: AppColors.primaryLight,
          width: 1,
        ),
      ),
    ),

    // Text Theme
    textTheme: TextTheme(
      displayLarge: TextStyle(
        color: AppColors.techBlue,
        fontSize: 32,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.5,
      ),
      displayMedium: TextStyle(
        color: AppColors.lightGray,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      bodyLarge: TextStyle(
        color: AppColors.lightGray,
        fontSize: 16,
      ),
      bodyMedium: TextStyle(
        color: AppColors.lightGray,
        fontSize: 14,
      ),
      labelLarge: TextStyle(
        color: AppColors.techBlue,
        fontSize: 14,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
    ),

    // Input Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.primaryDark,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.primaryLight),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.primaryLight),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors.techBlue, width: 2),
      ),
      hintStyle: TextStyle(color: AppColors.mediumGray),
      labelStyle: TextStyle(color: AppColors.lightGray),
    ),

    // FloatingActionButton Theme
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.accentOrange,
      foregroundColor: AppColors.white,
      elevation: 6,
    ),

    // Icon Theme
    iconTheme: IconThemeData(
      color: AppColors.techBlue,
      size: 24,
    ),

    // Divider Theme
    dividerTheme: DividerThemeData(
      color: AppColors.primaryLight,
      thickness: 1,
    ),
  );
}
