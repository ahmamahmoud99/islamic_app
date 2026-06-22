import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

abstract class AppTextStyles {
  static TextStyle get title32 => GoogleFonts.cairo(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryGold,
  );

  static TextStyle get title24 => GoogleFonts.cairo(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryGold,
  );

  static TextStyle get title20 => GoogleFonts.cairo(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryGold,
  );

  static TextStyle get body18 => GoogleFonts.cairo(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryGold,
  );

  static TextStyle get body16 => GoogleFonts.cairo(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryGold,
  );

  static TextStyle get body14 => GoogleFonts.cairo(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.primaryGold,
  );

  static TextStyle get body12 => GoogleFonts.cairo(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.primaryGold,
  );
}
