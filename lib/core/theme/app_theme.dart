/// File: lib/core/theme/app_theme.dart
/// Purpose: Complete theme configuration for light and dark modes
/// Dependencies: material.dart, app_colors.dart, app_text_styles.dart, app_dimensions.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/app_colors.dart';  ///  هنا خطا 
import '../constants/app_text_styles.dart';
import '../constants/app_dimensions.dart'; // here error 

/// Application theme configurations
/// Provides light and dark theme data with consistent design system
class AppTheme {
  // ════════════════════════════════════════════
  // Light Theme
  // ════════════════════════════════════════════
  
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      
      // ═══ Color Scheme ═══
      colorScheme: const ColorScheme.light(
        primary: AppColors.primaryDark,
        secondary: AppColors.primaryGold,
        surface: AppColors.cardWhite,
        background: AppColors.background,
        error: AppColors.error,
        onPrimary: AppColors.textOnDark,
        onSecondary: AppColors.textOnGold,
        onSurface: AppColors.textPrimary,
        onBackground: AppColors.textPrimary,
        onError: Colors.white,
      ),
      
      // ═══ Scaffold ═══
      scaffoldBackgroundColor: AppColors.background,
      
      // ═══ App Bar ═══
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: AppColors.textOnDark,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTextStyles.h4(color: AppColors.textOnDark),
        systemOverlayStyle: SystemUiOverlayStyle.light,
        iconTheme: const IconThemeData(
          color: AppColors.textOnDark,
          size: AppDimensions.iconM,
        ),
      ),
      
      // ═══ Card ═══
      cardTheme: CardTheme(
        color: AppColors.cardWhite,
        elevation: AppDimensions.cardElevation,
        shadowColor: AppColors.shadowColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
        ),
        margin: const EdgeInsets.symmetric(
          horizontal: AppDimensions.screenPaddingH,
          vertical: AppDimensions.spaceS,
        ),
      ),
      
      // ═══ Elevated Button ═══
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryDark,
          foregroundColor: AppColors.textOnDark,
          elevation: 2,
          minimumSize: const Size(
            double.infinity,
            AppDimensions.buttonHeight,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          ),
          textStyle: AppTextStyles.button(),
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.buttonPaddingH,
            vertical: AppDimensions.buttonPaddingV,
          ),
        ),
      ),
      
      // ═══ Text Button ═══
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primaryDark,
          textStyle: AppTextStyles.button(color: AppColors.primaryDark),
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.spaceM,
            vertical: AppDimensions.spaceS,
          ),
        ),
      ),
      
      // ═══ Outlined Button ═══
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primaryDark,
          side: const BorderSide(
            color: AppColors.primaryDark,
            width: AppDimensions.borderWidth,
          ),
          minimumSize: const Size(
            double.infinity,
            AppDimensions.buttonHeight,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          ),
          textStyle: AppTextStyles.button(color: AppColors.primaryDark),
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.buttonPaddingH,
            vertical: AppDimensions.buttonPaddingV,
          ),
        ),
      ),
      
      // ═══ Input Decoration ═══
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.cardWhite,
        contentPadding: const EdgeInsets.all(AppDimensions.inputPadding),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.inputRadius),
          borderSide: const BorderSide(
            color: AppColors.divider,
            width: AppDimensions.borderWidth,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.inputRadius),
          borderSide: const BorderSide(
            color: AppColors.divider,
            width: AppDimensions.borderWidth,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.inputRadius),
          borderSide: const BorderSide(
            color: AppColors.primaryDark,
            width: AppDimensions.borderWidthThick,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.inputRadius),
          borderSide: const BorderSide(
            color: AppColors.error,
            width: AppDimensions.borderWidth,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.inputRadius),
          borderSide: const BorderSide(
            color: AppColors.error,
            width: AppDimensions.borderWidthThick,
          ),
        ),
        labelStyle: AppTextStyles.label(),
        hintStyle: AppTextStyles.label(color: AppColors.textDisabled),
        errorStyle: AppTextStyles.caption(color: AppColors.error),
      ),
      
      // ═══ Floating Action Button ═══
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryGold,
        foregroundColor: AppColors.textOnGold,
        elevation: 4,
      ),
      
      // ═══ Bottom Navigation Bar ═══
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.cardWhite,
        selectedItemColor: AppColors.primaryGold,
        unselectedItemColor: AppColors.textSecondary,
        selectedLabelStyle: AppTextStyles.caption(color: AppColors.primaryGold),
        unselectedLabelStyle: AppTextStyles.caption(color: AppColors.textSecondary),
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      
      // ═══ Divider ═══
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: AppDimensions.dividerThickness,
        space: AppDimensions.spaceM,
      ),
      
      // ═══ Icon ═══
      iconTheme: const IconThemeData(
        color: AppColors.textPrimary,
        size: AppDimensions.iconM,
      ),
      
      // ═══ Chip ═══
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.background,
        selectedColor: AppColors.primaryGold,
        disabledColor: AppColors.textDisabled,
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spaceM,
          vertical: AppDimensions.spaceS,
        ),
        labelStyle: AppTextStyles.label(),
        secondaryLabelStyle: AppTextStyles.label(color: AppColors.textOnGold),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusS),
        ),
      ),
      
      // ═══ Dialog ═══
      dialogTheme: DialogTheme(
        backgroundColor: AppColors.cardWhite,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        ),
        titleTextStyle: AppTextStyles.h4(),
        contentTextStyle: AppTextStyles.bodyMedium(),
      ),
      
      // ═══ Progress Indicator ═══
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primaryGold,
        linearTrackColor: AppColors.progressBackground,
      ),
      
      // ═══ Text Theme ═══
      textTheme: TextTheme(
        displayLarge: AppTextStyles.h1(),
        displayMedium: AppTextStyles.h2(),
        displaySmall: AppTextStyles.h3(),
        headlineLarge: AppTextStyles.h3(),
        headlineMedium: AppTextStyles.h4(),
        headlineSmall: AppTextStyles.h5(),
        titleLarge: AppTextStyles.h4(),
        titleMedium: AppTextStyles.h5(),
        titleSmall: AppTextStyles.h6(),
        bodyLarge: AppTextStyles.bodyLarge(),
        bodyMedium: AppTextStyles.bodyMedium(),
        bodySmall: AppTextStyles.bodySmall(),
        labelLarge: AppTextStyles.button(),
        labelMedium: AppTextStyles.label(),
        labelSmall: AppTextStyles.caption(),
      ),
    );
  }
  
  // ════════════════════════════════════════════
  // Dark Theme
  // ════════════════════════════════════════════
  
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      
      // ═══ Color Scheme ═══
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryGold,
        secondary: AppColors.primaryDark,
        surface: AppColors.cardDark,
        background: AppColors.backgroundDark,
        error: AppColors.error,
        onPrimary: AppColors.textOnGold,
        onSecondary: AppColors.textOnDark,
        onSurface: AppColors.textOnDark,
        onBackground: AppColors.textOnDark,
        onError: Colors.white,
      ),
      
      // ═══ Scaffold ═══
      scaffoldBackgroundColor: AppColors.backgroundDark,
      
      // ═══ App Bar ═══
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.cardDark,
        foregroundColor: AppColors.textOnDark,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTextStyles.h4(color: AppColors.textOnDark),
        systemOverlayStyle: SystemUiOverlayStyle.light,
        iconTheme: const IconThemeData(
          color: AppColors.textOnDark,
          size: AppDimensions.iconM,
        ),
      ),
      
      // ═══ Card ═══
      cardTheme: CardTheme(
        color: AppColors.cardDark,
        elevation: AppDimensions.cardElevation,
        shadowColor: Colors.black45,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
        ),
        margin: const EdgeInsets.symmetric(
          horizontal: AppDimensions.screenPaddingH,
          vertical: AppDimensions.spaceS,
        ),
      ),
      
      // ═══ Elevated Button ═══
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryGold,
          foregroundColor: AppColors.textOnGold,
          elevation: 2,
          minimumSize: const Size(
            double.infinity,
            AppDimensions.buttonHeight,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          ),
          textStyle: AppTextStyles.button(color: AppColors.textOnGold),
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.buttonPaddingH,
            vertical: AppDimensions.buttonPaddingV,
          ),
        ),
      ),
      
      // ═══ Text Button ═══
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primaryGold,
          textStyle: AppTextStyles.button(color: AppColors.primaryGold),
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.spaceM,
            vertical: AppDimensions.spaceS,
          ),
        ),
      ),
      
      // ═══ Input Decoration ═══
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.cardDark,
        contentPadding: const EdgeInsets.all(AppDimensions.inputPadding),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.inputRadius),
          borderSide: BorderSide(
            color: AppColors.textSecondary.withOpacity(0.3),
            width: AppDimensions.borderWidth,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.inputRadius),
          borderSide: BorderSide(
            color: AppColors.textSecondary.withOpacity(0.3),
            width: AppDimensions.borderWidth,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.inputRadius),
          borderSide: const BorderSide(
            color: AppColors.primaryGold,
            width: AppDimensions.borderWidthThick,
          ),
        ),
        labelStyle: AppTextStyles.label(color: AppColors.textOnDark),
        hintStyle: AppTextStyles.label(color: AppColors.textSecondary),
      ),
      
      // ═══ Bottom Navigation Bar ═══
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.cardDark,
        selectedItemColor: AppColors.primaryGold,
        unselectedItemColor: AppColors.textSecondary,
        selectedLabelStyle: AppTextStyles.caption(color: AppColors.primaryGold),
        unselectedLabelStyle: AppTextStyles.caption(color: AppColors.textSecondary),
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      
      // ═══ Text Theme (Dark) ═══
      textTheme: TextTheme(
        displayLarge: AppTextStyles.h1(color: AppColors.textOnDark),
        displayMedium: AppTextStyles.h2(color: AppColors.textOnDark),
        displaySmall: AppTextStyles.h3(color: AppColors.textOnDark),
        headlineLarge: AppTextStyles.h3(color: AppColors.textOnDark),
        headlineMedium: AppTextStyles.h4(color: AppColors.textOnDark),
        headlineSmall: AppTextStyles.h5(color: AppColors.textOnDark),
        titleLarge: AppTextStyles.h4(color: AppColors.textOnDark),
        titleMedium: AppTextStyles.h5(color: AppColors.textOnDark),
        titleSmall: AppTextStyles.h6(color: AppColors.textOnDark),
        bodyLarge: AppTextStyles.bodyLarge(color: AppColors.textOnDark),
        bodyMedium: AppTextStyles.bodyMedium(color: AppColors.textOnDark),
        bodySmall: AppTextStyles.bodySmall(color: AppColors.textSecondary),
        labelLarge: AppTextStyles.button(color: AppColors.textOnGold),
        labelMedium: AppTextStyles.label(color: AppColors.textOnDark),
        labelSmall: AppTextStyles.caption(color: AppColors.textSecondary),
      ),
    );
  }
}