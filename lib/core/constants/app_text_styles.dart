/// File: lib/core/constants/app_text_styles.dart
/// Purpose: Typography system using Google Fonts (Poppins + Inter)
/// Dependencies: google_fonts, app_colors.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Application text styles using Poppins for headings and Inter for body text
abstract class AppTextStyles {
  // ════════════════════════════════════════════
  // Headings (Poppins Font)
  // ════════════════════════════════════════════
  
  /// H1 - Large page titles
  /// Size: 32px, Weight: Bold
  static TextStyle h1({Color? color}) => GoogleFonts.poppins(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: color ?? AppColors.textPrimary,
        height: 1.2,
      );

  /// H2 - Section headings
  /// Size: 28px, Weight: Bold
  static TextStyle h2({Color? color}) => GoogleFonts.poppins(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: color ?? AppColors.textPrimary,
        height: 1.3,
      );

  /// H3 - Sub-section headings
  /// Size: 24px, Weight: SemiBold
  static TextStyle h3({Color? color}) => GoogleFonts.poppins(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.textPrimary,
        height: 1.3,
      );

  /// H4 - Card titles
  /// Size: 20px, Weight: SemiBold
  static TextStyle h4({Color? color}) => GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.textPrimary,
        height: 1.4,
      );

  /// H5 - Small headings
  /// Size: 18px, Weight: SemiBold
  static TextStyle h5({Color? color}) => GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.textPrimary,
        height: 1.4,
      );

  /// H6 - Smallest headings
  /// Size: 16px, Weight: SemiBold
  static TextStyle h6({Color? color}) => GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.textPrimary,
        height: 1.5,
      );

  // ════════════════════════════════════════════
  // Body Text (Inter Font)
  // ════════════════════════════════════════════

  /// Body Large - Main content
  /// Size: 16px, Weight: Regular
  static TextStyle bodyLarge({Color? color}) => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: color ?? AppColors.textPrimary,
        height: 1.5,
      );

  /// Body Medium - Secondary content
  /// Size: 14px, Weight: Regular
  static TextStyle bodyMedium({Color? color}) => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: color ?? AppColors.textPrimary,
        height: 1.5,
      );

  /// Body Small - Captions, hints
  /// Size: 12px, Weight: Regular
  static TextStyle bodySmall({Color? color}) => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: color ?? AppColors.textSecondary,
        height: 1.4,
      );

  // ════════════════════════════════════════════
  // Special Styles
  // ════════════════════════════════════════════

  /// Button text
  /// Size: 16px, Weight: SemiBold
  static TextStyle button({Color? color}) => GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.textOnDark,
        height: 1.2,
        letterSpacing: 0.5,
      );

  /// Label text (for inputs, form fields)
  /// Size: 14px, Weight: Medium
  static TextStyle label({Color? color}) => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: color ?? AppColors.textSecondary,
        height: 1.4,
      );

  /// Caption text (small descriptions)
  /// Size: 12px, Weight: Regular
  static TextStyle caption({Color? color}) => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: color ?? AppColors.textSecondary,
        height: 1.3,
      );

  /// Overline text (above headings)
  /// Size: 10px, Weight: Medium, Uppercase
  static TextStyle overline({Color? color}) => GoogleFonts.inter(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        color: color ?? AppColors.textSecondary,
        height: 1.6,
        letterSpacing: 1.5,
      );

  // ════════════════════════════════════════════
  // Word-specific Styles
  // ════════════════════════════════════════════

  /// Word title (large, bold)
  /// Size: 28px, Weight: Bold
  static TextStyle wordTitle({Color? color}) => GoogleFonts.poppins(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: color ?? AppColors.primaryDark,
        height: 1.2,
      );

  /// IPA pronunciation
  /// Size: 16px, Weight: Regular, Italic
  static TextStyle ipa({Color? color}) => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.italic,
        color: color ?? AppColors.textSecondary,
        height: 1.5,
      );

  /// Word definition
  /// Size: 14px, Weight: Regular
  static TextStyle definition({Color? color}) => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: color ?? AppColors.textPrimary,
        height: 1.6,
      );

  /// Word example (italic)
  /// Size: 14px, Weight: Regular, Italic
  static TextStyle example({Color? color}) => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.italic,
        color: color ?? AppColors.textSecondary,
        height: 1.6,
      );

  /// Part of speech tag (noun, verb, etc.)
  /// Size: 12px, Weight: Medium
  static TextStyle partOfSpeech({Color? color}) => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: color ?? AppColors.primaryGold,
        height: 1.3,
      );

  // ════════════════════════════════════════════
  // Stat/Number Styles
  // ════════════════════════════════════════════

  /// Large number display (streak count, progress)
  /// Size: 48px, Weight: Bold
  static TextStyle numberLarge({Color? color}) => GoogleFonts.poppins(
        fontSize: 48,
        fontWeight: FontWeight.bold,
        color: color ?? AppColors.primaryGold,
        height: 1.2,
      );

  /// Medium number display
  /// Size: 32px, Weight: Bold
  static TextStyle numberMedium({Color? color}) => GoogleFonts.poppins(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: color ?? AppColors.primaryGold,
        height: 1.2,
      );

  /// Small number display
  /// Size: 20px, Weight: SemiBold
  static TextStyle numberSmall({Color? color}) => GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.primaryGold,
        height: 1.2,
      );

  // ════════════════════════════════════════════
  // Helper Methods
  // ════════════════════════════════════════════

  /// Apply bold weight to any TextStyle
  static TextStyle bold(TextStyle style) {
    return style.copyWith(fontWeight: FontWeight.bold);
  }

  /// Apply italic style to any TextStyle
  static TextStyle italic(TextStyle style) {
    return style.copyWith(fontStyle: FontStyle.italic);
  }

  /// Apply custom color to any TextStyle
  static TextStyle withColor(TextStyle style, Color color) {
    return style.copyWith(color: color);
  }

  /// Apply opacity to any TextStyle
  static TextStyle withOpacity(TextStyle style, double opacity) {
    return style.copyWith(
      color: style.color?.withOpacity(opacity),
    );
  }
}