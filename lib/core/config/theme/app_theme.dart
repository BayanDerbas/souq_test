import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../constants/app_colors.dart';
import 'app_dimensions.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.white,
    primaryColor: AppColors.primaryPurple,

    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryPurple,
      secondary: AppColors.lightPurple,
      surface: AppColors.cardBackground,
      onPrimary: AppColors.white,
      onSecondary: AppColors.textDark,
      onSurface: AppColors.textDark,
      error: AppColors.error,
      onError: AppColors.white,
    ),

    textTheme: GoogleFonts.cairoTextTheme(
      TextTheme(
        displayLarge: const TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColors.textDark,
          fontSize: 40,
        ),
        headlineLarge: const TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColors.textDark,
          fontSize: AppDimensions.fontXXL,
        ),
        headlineMedium: const TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColors.textDark,
          fontSize: AppDimensions.fontXL,
        ),
        headlineSmall: const TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColors.textDark,
          fontSize: AppDimensions.fontL,
        ),
        titleLarge: const TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColors.textDark,
          fontSize: AppDimensions.fontM,
        ),
        titleMedium: const TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.textDark,
          fontSize: AppDimensions.fontSM,
        ),
        titleSmall: const TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.textDark,
          fontSize: AppDimensions.fontS,
        ),
        bodyLarge: const TextStyle(
          fontWeight: FontWeight.normal,
          color: AppColors.textDark,
          fontSize: AppDimensions.fontM,
        ),
        bodyMedium: const TextStyle(
          fontWeight: FontWeight.normal,
          color: AppColors.textDark,
          fontSize: AppDimensions.fontS,
        ),
        bodySmall: const TextStyle(
          fontWeight: FontWeight.normal,
          color: AppColors.textMuted,
          fontSize: AppDimensions.fontXS,
        ),
        labelLarge: const TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.white,
          fontSize: AppDimensions.fontM,
        ),
      ),
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primaryPurple,
      foregroundColor: AppColors.white,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: AppColors.white),
    ),

    cardTheme: CardThemeData(
      color: AppColors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      ),
    ),

    dividerColor: AppColors.lightGrey,

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.white,
      hintStyle: GoogleFonts.cairo(
        fontSize: AppDimensions.fontM,
        fontWeight: FontWeight.normal,
        color: AppColors.textMuted,
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spaceL,
        vertical: AppDimensions.spaceM,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        borderSide: const BorderSide(color: AppColors.inputBorder, width: 1.4),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        borderSide: const BorderSide(color: AppColors.inputBorder, width: 1.4),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        borderSide: const BorderSide(color: AppColors.primaryPurple, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        borderSide: const BorderSide(color: AppColors.error, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        borderSide: const BorderSide(color: AppColors.error, width: 2),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryPurple,
        foregroundColor: AppColors.white,
        elevation: 0,
        textStyle: GoogleFonts.cairo(
          fontSize: AppDimensions.fontL,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spaceL,
          vertical: AppDimensions.spaceS,
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primaryPurple,
        textStyle: GoogleFonts.cairo(
          fontSize: AppDimensions.fontM,
          fontWeight: FontWeight.w600,
        ),
        side: const BorderSide(color: AppColors.primaryPurple),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        ),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primaryPurple,
        textStyle: GoogleFonts.cairo(
          fontSize: AppDimensions.fontS,
          fontWeight: FontWeight.normal,
        ),
      ),
    ),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryPurple,
      foregroundColor: AppColors.white,
    ),

    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? AppColors.primaryPurple
            : AppColors.white,
      ),
    ),

    radioTheme: RadioThemeData(
      fillColor:
          WidgetStateProperty.resolveWith((states) => AppColors.primaryPurple),
    ),

    switchTheme: SwitchThemeExtension.theme,

    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.primaryPurple,
    ),

    tooltipTheme: TooltipThemeData(
      textStyle: GoogleFonts.cairo(
        fontSize: AppDimensions.fontS,
        fontWeight: FontWeight.normal,
        color: AppColors.white,
      ),
      decoration: BoxDecoration(
        color: AppColors.primaryPurple,
        borderRadius: BorderRadius.circular(AppDimensions.radiusS),
      ),
    ),
  );
}

extension SwitchThemeExtension on Switch {
  static SwitchThemeData get theme => SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => AppColors.white,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.primaryPurple
              : AppColors.grey.withValues(alpha: 0.3),
        ),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
        trackOutlineWidth: WidgetStateProperty.all(0),
      );
}
