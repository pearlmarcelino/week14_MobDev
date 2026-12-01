import 'package:material_ui/material_ui.dart';

class AppColors {
  static const Color pink = Color(0xFFE64980);
  static const Color lightPink = Color(0xFFFFE8F0);
  static const Color text = Color(0xFF111111);
  static const Color grey = Color(0xFF8A8A8A);
}

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      fontFamily: 'Poppins',
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.pink).copyWith(
        primary: AppColors.pink,
        onPrimary: Colors.white,
        surface: Colors.white,
        onSurface: AppColors.text,
      ),
      scaffoldBackgroundColor: Colors.white,
      textTheme: const TextTheme(
        // Screen title
        headlineMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: AppColors.text,
        ),
        // Subject name and detail values
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.text,
        ),
        // Normal text
        bodyMedium: TextStyle(fontSize: 14, color: AppColors.text),
        // Small labels
        bodySmall: TextStyle(fontSize: 12, color: AppColors.grey),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.pink,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(54),
          shape: const StadiumBorder(),
          textStyle: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.text,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
