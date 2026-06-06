/// File: lib/core/constants/app_colors.dart
/// Purpose: Define application color palette based on UI design system
/// Dependencies: flutter/material.dart

import 'package:flutter/material.dart';

/// Application-wide color constants extracted from TOEFL Buddy design system
/// 
/// Color Palette:
/// - Primary Dark (#2C3E50): Headers, dark cards, primary actions
/// - Primary Gold (#C68A3F): Highlights, streaks, active states
/// - Background (#F5F0E8): Main screen background (off-white)
/// - Card White (#FFFFFF): Card backgrounds
/// - Success (#4CAF50): Completed tasks, correct answers
/// - Error (#E53935): Wrong answers, error states
abstract class AppColors {
  // ════════════════════════════════════════════
  // Primary Colors
  // ════════════════════════════════════════════
  
  /// Main dark color used for headers and primary UI elements
  /// Hex: #2C3E50
  static const Color primaryDark = Color(0xFF2C3E50);
  
  /// Accent gold color for highlights and special elements
  /// Hex: #C68A3F
  static const Color primaryGold = Color(0xFFC68A3F);
  
  // ════════════════════════════════════════════
  // Background Colors
  // ════════════════════════════════════════════
  
  /// Main background color (off-white)
  /// Hex: #F5F0E8
  static const Color background = Color(0xFFF5F0E8);
  
  /// Card background color (pure white)
  /// Hex: #FFFFFF
  static const Color cardWhite = Color(0xFFFFFFFF);
  
  /// Dark mode background
  /// Hex: #1A1A1A
  static const Color backgroundDark = Color(0xFF1A1A1A);
  
  /// Dark mode card background
  /// Hex: #2D2D2D
  static const Color cardDark = Color(0xFF2D2D2D);
  
  // ════════════════════════════════════════════
  // Semantic Colors
  // ════════════════════════════════════════════
  
  /// Success state color (completed tasks, correct answers)
  /// Hex: #4CAF50
  static const Color success = Color(0xFF4CAF50);
  
  /// Error state color (wrong answers, validation errors)
  /// Hex: #E53935
  static const Color error = Color(0xFFE53935);
  
  /// Warning color
  /// Hex: #FF9800
  static const Color warning = Color(0xFFFF9800);
  
  /// Info color
  /// Hex: #2196F3
  static const Color info = Color(0xFF2196F3);
  
  // ════════════════════════════════════════════
  // Text Colors
  // ════════════════════════════════════════════
  
  /// Primary text color (dark)
  /// Hex: #212121
  static const Color textPrimary = Color(0xFF212121);
  
  /// Secondary text color (gray)
  /// Hex: #757575
  static const Color textSecondary = Color(0xFF757575);
  
  /// Disabled text color
  /// Hex: #BDBDBD
  static const Color textDisabled = Color(0xFFBDBDBD);
  
  /// Text on dark background
  /// Hex: #FFFFFF
  static const Color textOnDark = Color(0xFFFFFFFF);
  
  /// Text on gold background
  /// Hex: #FFFFFF
  static const Color textOnGold = Color(0xFFFFFFFF);
  
  // ════════════════════════════════════════════
  // Review Quality Colors (SM-2 Algorithm)
  // ════════════════════════════════════════════
  
  /// "Again" button color (quality = 0)
  /// Hex: #E53935
  static const Color reviewAgain = error;
  
  /// "Hard" button color (quality = 2)
  /// Hex: #FF9800
  static const Color reviewHard = warning;
  
  /// "Good" button color (quality = 4)
  /// Hex: #2196F3
  static const Color reviewGood = info;
  
  /// "Easy" button color (quality = 5)
  /// Hex: #4CAF50
  static const Color reviewEasy = success;
  
  // ════════════════════════════════════════════
  // Gradient Colors
  // ════════════════════════════════════════════
  
  /// Primary gradient (Dark to Gold)
  /// Used for: "Check with AI" button, special CTAs
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryDark, primaryGold],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  /// Gold shimmer gradient for streak cards
  static const LinearGradient goldShimmer = LinearGradient(
    colors: [
      Color(0xFFD4A557),
      primaryGold,
      Color(0xFFE8C488),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // ════════════════════════════════════════════
  // Shadow & Overlay Colors
  // ════════════════════════════════════════════
  
  /// Card shadow color (8% opacity of primaryDark)
  /// Used for elevation effects
  static final Color shadowColor = primaryDark.withOpacity(0.08);
  
  /// Overlay color for modals and dialogs
  static final Color overlay = const Color(0xFF000000).withOpacity(0.5);
  
  /// Divider color
  /// Hex: #E0E0E0
  static const Color divider = Color(0xFFE0E0E0);
  
  // ════════════════════════════════════════════
  // Special UI Colors
  // ════════════════════════════════════════════
  
  /// Bookmark active color
  static const Color bookmarkActive = primaryGold;
  
  /// Bookmark inactive color
  static const Color bookmarkInactive = Color(0xFFBDBDBD);
  
  /// Progress bar background
  static const Color progressBackground = Color(0xFFE0E0E0);
  
  /// Progress bar fill (gold)
  static const Color progressFill = primaryGold;
  
  /// Streak flame color
  static const Color streakFlame = Color(0xFFFF6B35);
  
  // ════════════════════════════════════════════
  // Helper Methods
  // ════════════════════════════════════════════
  
  /// Get color with custom opacity
  /// 
  /// Example:
  /// ```dart
  /// final lightGold = AppColors.withOpacity(AppColors.primaryGold, 0.3);
  /// ```
  static Color withOpacity(Color color, double opacity) {
    return color.withOpacity(opacity);
  }
  
  /// Get appropriate text color based on background luminance
  /// Returns white for dark backgrounds, dark for light backgrounds
  static Color getContrastingTextColor(Color backgroundColor) {
    final luminance = backgroundColor.computeLuminance();
    return luminance > 0.5 ? textPrimary : textOnDark;
  }
}