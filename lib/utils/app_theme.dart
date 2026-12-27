import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

class AppTheme {
  static const TextStyle _heroHeading = TextStyle(
    color: AppColors.navy,
    fontSize: 34,
    height: 1.18,
    fontWeight: FontWeight.w700,
  );
  static const TextStyle _brand = TextStyle(
    color: AppColors.navy,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.5,
  );
  static const TextStyle _pageHeading = TextStyle(
    color: AppColors.navy,
    fontSize: 30,
    fontWeight: FontWeight.w700,
  );
  static const TextStyle _sectionHeading = TextStyle(
    color: AppColors.navy,
    fontSize: 26,
    fontWeight: FontWeight.w700,
  );
  static const TextStyle _subtitle = TextStyle(
    color: Color(0xFF667085),
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );
  static const TextStyle _body = TextStyle(
    color: Color(0xFF667085),
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );
  static const TextStyle _compactBody = TextStyle(
    color: AppColors.navy,
    fontSize: 13,
    height: 1.45,
    fontWeight: FontWeight.w400,
  );
  static const TextStyle _button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle _fieldLabel = TextStyle(
    color: AppColors.navy,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle _link = TextStyle(
    color: AppColors.primaryBlue,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle _caption = TextStyle(
    color: Color(0xFF8995A7),
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );
  static const TextTheme _textTheme = TextTheme(
    displaySmall: _heroHeading,
    headlineLarge: _brand,
    headlineMedium: _pageHeading,
    headlineSmall: _sectionHeading,
    titleSmall: _fieldLabel,
    bodyLarge: _subtitle,
    bodyMedium: _body,
    bodySmall: _compactBody,
    labelLarge: _button,
    labelMedium: _link,
    labelSmall: _caption,
  );

  static final ThemeData light = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    textTheme: _textTheme,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primaryBlue,
      primary: AppColors.primaryBlue,
      surface: AppColors.white,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFD8E0EC)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFD8E0EC)),
      ),
      hintStyle: _body.copyWith(color: const Color(0xFF98A2B3)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primaryBlue, width: 1.5),
      ),
    ),
  );
}
