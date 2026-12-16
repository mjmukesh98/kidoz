import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get jungleTheme {
    final base = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.softCream,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.jungleGreen,
        primary: AppColors.jungleGreen,
        secondary: AppColors.sunshineYellow,
        tertiary: AppColors.coralOrange,
        surface: AppColors.softCream,
      ),
    );

    return base.copyWith(
      textTheme: GoogleFonts.nunitoTextTheme(base.textTheme).copyWith(
        displayLarge: AppTextStyles.displayLarge(),
        displayMedium: AppTextStyles.displayMedium(),
        headlineSmall: AppTextStyles.headline(),
        titleMedium: AppTextStyles.title(),
        bodyLarge: AppTextStyles.body(),
        bodyMedium: AppTextStyles.bodySmall(),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: AppColors.cardWhite,
        elevation: 6,
        shadowColor: AppColors.softShadow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
    );
  }
}
