import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,

      brightness: Brightness.light,
      fontFamily: GoogleFonts.cairo().fontFamily,
      scaffoldBackgroundColor: AppColors.background,

      primaryColor: AppColors.primary,

      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        secondary: AppColors.secondary,
        tertiary: AppColors.tertiary,
        surface: AppColors.whiteSurface,
        error: AppColors.error,
        onSurface: AppColors.onSurface,
        outline: AppColors.outline,
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.onSurface,
        elevation: AppSizes.size0,
        centerTitle: true,
      ),

      cardTheme: CardThemeData(
        color: AppColors.whiteSurface,
        elevation: AppSizes.size0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.size16),
          side: const BorderSide(color: AppColors.outline),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          elevation: AppSizes.size0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.size12),
          ),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceContainer,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.size12),
          borderSide: const BorderSide(color: AppColors.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.size12),
          borderSide: const BorderSide(color: AppColors.outline),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,

      brightness: Brightness.dark,
      fontFamily: GoogleFonts.cairo().fontFamily,
      scaffoldBackgroundColor: AppColors.darkBackground,

      primaryColor: AppColors.primary,

      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        secondary: AppColors.secondary,
        tertiary: AppColors.border,
        surface: AppColors.darkBackground,
        error: AppColors.error,
        onSurface: AppColors.background,
        outline: AppColors.darkOutline,
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.darkBackground,
        foregroundColor: AppColors.background,
        elevation: AppSizes.size0,
        centerTitle: true,
      ),

      cardTheme: CardThemeData(
        color: AppColors.darkSurface,
        elevation: AppSizes.size0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.size16),
          side: const BorderSide(color: AppColors.darkOutline),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          elevation: AppSizes.size0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.size12),
          ),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.darkSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.size12),
          borderSide: const BorderSide(color: AppColors.darkOutline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.size12),
          borderSide: const BorderSide(color: AppColors.darkOutline),
        ),
      ),
    );
  }
}
