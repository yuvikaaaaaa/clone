import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTextStyles {
  // Headlines
  static const headlineLarge = TextStyle(
    fontFamily: 'SpaceGrotesk',
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryDark,
  );

  static const headlineMedium = TextStyle(
    fontFamily: 'SpaceGrotesk',
    fontSize: 24,
    color: AppColors.primaryDark,
    fontWeight: FontWeight.w600,
  );

  // Body
  static const bodyLarge = TextStyle(
    fontFamily: 'Manrope',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryDark,
  );

  static const bodyMedium = TextStyle(fontFamily: 'PlusJakarta', fontSize: 14);

  // Label / Buttons
  static const label = TextStyle(
    fontFamily: 'Manrope',
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.primaryDark,
  );
}
