import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import 'text_styles.dart';

abstract class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      scaffoldBackgroundColor: AppColors.darkBg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryGold,
        brightness: Brightness.dark,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.primaryGold),
        titleTextStyle: AppTextStyles.title20,
      ),
      textTheme: TextTheme(
        titleLarge: AppTextStyles.title24,
        titleMedium: AppTextStyles.title20,
        bodyLarge: AppTextStyles.body16,
        bodyMedium: AppTextStyles.body14,
        bodySmall: AppTextStyles.body12,
      ),
      useMaterial3: true,
    );
  }
}
