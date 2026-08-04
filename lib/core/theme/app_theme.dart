import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Central theme. Readex Pro = headings/numbers/buttons.
/// IBM Plex Sans Arabic = body text. Matches the two fonts in the design.
class AppTheme {
  AppTheme._();

static ThemeData get dark {
    final base = ThemeData.dark();

    return base.copyWith(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.inkDeep,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.teal,
        secondary: AppColors.tealDeep,
        surface: AppColors.darkSurface,
      ),
      textTheme: GoogleFonts.ibmPlexSansArabicTextTheme(base.textTheme)
          .copyWith(
        headlineLarge: GoogleFonts.readexPro(
          fontSize: 27,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        titleMedium: GoogleFonts.readexPro(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        bodyMedium: GoogleFonts.ibmPlexSansArabic(
          fontSize: 14.5,
          height: 1.9,
          color: const Color(0xFFB9CEDA),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.inkDeep,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
    );
  }



  static ThemeData get light {
    final base = ThemeData.light();

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.paper,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.ink,
        secondary: AppColors.teal,
        surface: AppColors.paper,
      ),
      textTheme: GoogleFonts.ibmPlexSansArabicTextTheme(base.textTheme)
          .copyWith(
        headlineLarge: GoogleFonts.readexPro(
          fontSize: 27,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
        titleMedium: GoogleFonts.readexPro(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
        bodyMedium: GoogleFonts.ibmPlexSansArabic(
          fontSize: 14.5,
          height: 1.9,
          color: AppColors.inkSoft,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        elevation: 0,
      ),
    );
  }
}