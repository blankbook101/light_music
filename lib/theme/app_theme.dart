import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const bg = Color(0xFF0C0B0D);
  static const surface = Color(0xFF18161A);
  static const surface2 = Color(0xFF211E23);
  static const accent1 = Color(0xFFFF8A5B);
  static const accent2 = Color(0xFFFFC978);
  static const text = Color(0xFFF6F1EA);
  static const dim = Color(0xFF928D94);
}

class AppTheme {
  static ThemeData get dark {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.bg,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.accent1,
        secondary: AppColors.accent2,
        surface: AppColors.surface,
      ),
      textTheme: GoogleFonts.interTextTheme(base.textTheme).copyWith(
        headlineMedium: GoogleFonts.sora(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          color: AppColors.text,
          letterSpacing: -0.2,
        ),
        titleMedium: GoogleFonts.sora(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.text,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 13,
          color: AppColors.text,
        ),
      ),
    );
  }
}
