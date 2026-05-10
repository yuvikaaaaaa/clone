import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

class AppTheme {
  // 🌿 LIGHT
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,

    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: Colors.white,
      secondary: AppColors.secondary,
      onSecondary: Colors.white,
      error: Colors.red,
      onError: Colors.white,
      surface: AppColors.neutral,
      onSurface: Colors.black,
    ),

    scaffoldBackgroundColor: AppColors.neutral,

    textTheme: const TextTheme(
      headlineLarge: AppTextStyles.headlineLarge,
      headlineMedium: AppTextStyles.headlineMedium,
      bodyLarge: AppTextStyles.bodyLarge,
      bodyMedium: AppTextStyles.bodyMedium,
      labelLarge: AppTextStyles.label,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );

  // 🌑 DARK
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,

    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.primaryDark,
      onPrimary: Colors.white,
      secondary: AppColors.secondaryDark,
      onSecondary: Colors.white,
      error: Colors.red,
      onError: Colors.white,
      surface: AppColors.neutralDark,
      onSurface: Colors.white,
    ),

    scaffoldBackgroundColor: AppColors.neutralDark,

    textTheme: const TextTheme(
      headlineLarge: AppTextStyles.headlineLarge,
      headlineMedium: AppTextStyles.headlineMedium,
      bodyLarge: AppTextStyles.bodyLarge,
      bodyMedium: AppTextStyles.bodyMedium,
      labelLarge: AppTextStyles.label,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: Colors.white,
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.black12,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}

// import 'package:flutter/material.dart';
// import 'app_colors.dart';
// import 'app_text_styles.dart';

// class AppTheme {
//   // 🌿 LIGHT
//   static ThemeData lightTheme = ThemeData(
//     brightness: Brightness.light,

//     colorScheme: ColorScheme(
//       brightness: Brightness.light,
//       primary: AppColors.primary,
//       onPrimary: Colors.white,
//       secondary: AppColors.secondary,
//       onSecondary: Colors.white,
//       error: Colors.red,
//       onError: Colors.white,
//       surface: AppColors.neutral,
//       onSurface: Colors.black,
//     ),

//     scaffoldBackgroundColor: AppColors.neutral,

//     textTheme: const TextTheme(
//       headlineLarge: AppTextStyles.headlineLarge,
//       headlineMedium: AppTextStyles.headlineMedium,
//       bodyLarge: AppTextStyles.bodyLarge,
//       bodyMedium: AppTextStyles.bodyMedium,
//       labelLarge: AppTextStyles.label,
//     ),

//     elevatedButtonTheme: ElevatedButtonThemeData(
//       style: ElevatedButton.styleFrom(
//         backgroundColor: AppColors.primary,
//         foregroundColor: Colors.white,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       ),
//     ),

//     inputDecorationTheme: InputDecorationTheme(
//       filled: true,
//       fillColor: Colors.white,
//       border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//     ),
//   );

//   // 🌑 DARK - TerraForma Dark
//   static ThemeData darkTheme = ThemeData(
//     brightness: Brightness.dark,

//     colorScheme: ColorScheme(
//       brightness: Brightness.dark,
//       primary: AppColors.primaryDark,
//       onPrimary: Colors.white,
//       secondary: AppColors.secondaryDark,
//       onSecondary: Colors.white,
//       error: AppColors.glowRed,
//       onError: Colors.white,
//       surface: AppColors.tertiaryDark,
//       onSurface: Colors.white,
//     ),

//     scaffoldBackgroundColor: AppColors.naturelGreen,

//     textTheme: const TextTheme(
//       headlineLarge: AppTextStyles.headlineLarge,
//       headlineMedium: AppTextStyles.headlineMedium,
//       bodyLarge: AppTextStyles.bodyLarge,
//       bodyMedium: AppTextStyles.bodyMedium,
//       labelLarge: AppTextStyles.label,
//     ),

//     elevatedButtonTheme: ElevatedButtonThemeData(
//       style: ElevatedButton.styleFrom(
//         backgroundColor: AppColors.primaryDark,
//         foregroundColor: Colors.white,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       ),
//     ),

//     inputDecorationTheme: InputDecorationTheme(
//       filled: true,
//       fillColor: AppColors.darkCardBackground,
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12),
//         borderSide: const BorderSide(color: AppColors.primaryDark),
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12),
//         borderSide: const BorderSide(color: AppColors.glowGreen, width: 2),
//       ),
//     ),
//   );
// }
