import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const background = Color(0xFF0E0E0F);
  static const surface = Color(0xFF161617);
  static const surface2 = Color(0xFF1C1C1E);
  static const surface3 = Color(0xFF242426);
  static const border = Color(0x14FFFFFF);
  static const border2 = Color(0x24FFFFFF);

  static const textPrimary = Color(0xFFF5F4F0);
  static const textSecondary = Color(0xFFA8A6A0);
  static const textMuted = Color(0xFF6B6968);

  static const green = Color(0xFF1D9E75);
  static const greenLight = Color(0xFF9FE1CB);
  static const purple = Color(0xFF7F77DD);
  static const blue = Color(0xFF378ADD);
  static const orange = Color(0xFFD85A30);
  static const orangeLight = Color(0xFFF0997B);
  static const yellow = Color(0xFFFAC775);
}

class AppTheme {
  static ThemeData get dark {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.green,
        surface: AppColors.surface,
      ),
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme).copyWith(
        bodyLarge: GoogleFonts.inter(color: AppColors.textPrimary),
        bodyMedium: GoogleFonts.inter(color: AppColors.textPrimary),
        bodySmall: GoogleFonts.inter(color: AppColors.textMuted),
      ),
    );
  }
}
