import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle displayLarge({Color color = AppColors.textDark}) {
    return GoogleFonts.fredoka(
      fontSize: 34,
      fontWeight: FontWeight.w700,
      color: color,
      height: 1.15,
      letterSpacing: 0.3,
    );
  }

  static TextStyle displayMedium({Color color = AppColors.textDark}) {
    return GoogleFonts.fredoka(
      fontSize: 26,
      fontWeight: FontWeight.w700,
      color: color,
      height: 1.2,
    );
  }

  static TextStyle headline({Color color = AppColors.textDark}) {
    return GoogleFonts.fredoka(
      fontSize: 21,
      fontWeight: FontWeight.w600,
      color: color,
      height: 1.25,
    );
  }

  static TextStyle title({Color color = AppColors.textDark}) {
    return GoogleFonts.fredoka(
      fontSize: 17,
      fontWeight: FontWeight.w600,
      color: color,
      height: 1.25,
    );
  }

  static TextStyle body({Color color = AppColors.textDark}) {
    return GoogleFonts.nunito(
      fontSize: 15,
      fontWeight: FontWeight.w700,
      color: color,
      height: 1.4,
    );
  }

  static TextStyle bodySmall({Color color = AppColors.textMuted}) {
    return GoogleFonts.nunito(
      fontSize: 13,
      fontWeight: FontWeight.w700,
      color: color,
      height: 1.35,
    );
  }

  static TextStyle button({Color color = AppColors.pureWhite, double size = 18}) {
    return GoogleFonts.fredoka(
      fontSize: size,
      fontWeight: FontWeight.w700,
      color: color,
      letterSpacing: 0.4,
    );
  }
}
