/// File: lib/core/constants/app_dimensions.dart
/// Purpose: Define spacing, sizing, and radius constants for consistent UI
/// Dependencies: None (pure Dart constants)

/// Application-wide dimension constants following 8px base unit system
/// 
/// Design System:
/// - Base unit: 8px
/// - Spacing scale: 4, 8, 16, 24, 32, 40, 48, 64
/// - Border radius scale: 8, 12, 16, 24
abstract class AppDimensions {
  // ════════════════════════════════════════════
  // Base Unit
  // ════════════════════════════════════════════
  
  /// Base spacing unit (8px)
  /// All other spacing values are multiples of this
  static const double baseUnit = 8.0;
  
  // ════════════════════════════════════════════
  // Spacing Scale (based on 8px system)
  // ════════════════════════════════════════════
  
  /// Extra small spacing (4px) - 0.5 × baseUnit
  /// Usage: Icon padding, minimal gaps
  static const double spaceXS = baseUnit * 0.5; // 4.0
  
  /// Small spacing (8px) - 1 × baseUnit
  /// Usage: Between related elements
  static const double spaceS = baseUnit; // 8.0
  
  /// Medium spacing (16px) - 2 × baseUnit
  /// Usage: Standard padding, gaps between components
  static const double spaceM = baseUnit * 2; // 16.0
  
  /// Large spacing (24px) - 3 × baseUnit
  /// Usage: Section spacing, card padding
  static const double spaceL = baseUnit * 3; // 24.0
  
  /// Extra large spacing (32px) - 4 × baseUnit
  /// Usage: Screen padding, major sections
  static const double spaceXL = baseUnit * 4; // 32.0
  
  /// 2X large spacing (40px) - 5 × baseUnit
  static const double space2XL = baseUnit * 5; // 40.0
  
  /// 3X large spacing (48px) - 6 × baseUnit
  static const double space3XL = baseUnit * 6; // 48.0
  
  /// 4X large spacing (64px) - 8 × baseUnit
  static const double space4XL = baseUnit * 8; // 64.0
  
  // ════════════════════════════════════════════
  // Border Radius
  // ════════════════════════════════════════════
  
  /// Small radius (8px)
  /// Usage: Small buttons, chips
  static const double radiusS = 8.0;
  
  /// Medium radius (12px)
  /// Usage: Standard cards, inputs
  static const double radiusM = 12.0;
  
  /// Large radius (16px)
  /// Usage: Large cards, bottom sheets
  static const double radiusL = 16.0;
  
  /// Extra large radius (24px)
  /// Usage: Modals, dialogs
  static const double radiusXL = 24.0;
  
  /// Circular radius (9999px)
  /// Usage: Fully rounded elements (avatars, FABs)
  static const double radiusCircular = 9999.0;
  
  // ════════════════════════════════════════════
  // Icon Sizes
  // ════════════════════════════════════════════
  
  /// Small icon (16px)
  static const double iconS = 16.0;
  
  /// Medium icon (24px) - Material Design standard
  static const double iconM = 24.0;
  
  /// Large icon (32px)
  static const double iconL = 32.0;
  
  /// Extra large icon (48px)
  static const double iconXL = 48.0;
  
  // ════════════════════════════════════════════
  // Button Dimensions
  // ════════════════════════════════════════════
  
  /// Minimum button height (44px) - iOS HIG recommendation
  static const double buttonMinHeight = 44.0;
  
  /// Standard button height (48px)
  static const double buttonHeight = 48.0;
  
  /// Large button height (56px)
  static const double buttonHeightL = 56.0;
  
  /// Button horizontal padding
  static const double buttonPaddingH = spaceL; // 24.0
  
  /// Button vertical padding
  static const double buttonPaddingV = spaceM; // 16.0
  
  // ════════════════════════════════════════════
  // Card Dimensions
  // ════════════════════════════════════════════
  
  /// Card padding
  static const double cardPadding = spaceL; // 24.0
  
  /// Card elevation (shadow height)
  static const double cardElevation = 4.0;
  
  /// Card border radius
  static const double cardRadius = radiusL; // 16.0
  
  // ════════════════════════════════════════════
  // Input Field Dimensions
  // ════════════════════════════════════════════
  
  /// Input field height
  static const double inputHeight = 56.0;
  
  /// Input field border radius
  static const double inputRadius = radiusM; // 12.0
  
  /// Input field padding
  static const double inputPadding = spaceM; // 16.0;
  
  // ════════════════════════════════════════════
  // Screen Padding
  // ════════════════════════════════════════════
  
  /// Standard horizontal screen padding
  static const double screenPaddingH = spaceL; // 24.0
  
  /// Standard vertical screen padding
  static const double screenPaddingV = spaceM; // 16.0
  
  // ════════════════════════════════════════════
  // App Bar
  // ════════════════════════════════════════════
  
  /// AppBar height (Material Design standard)
  static const double appBarHeight = 56.0;
  
  /// SliverAppBar expanded height
  static const double appBarExpandedHeight = 120.0;
  
  // ════════════════════════════════════════════
  // Bottom Navigation
  // ════════════════════════════════════════════
  
  /// Bottom navigation bar height
  static const double bottomNavHeight = 60.0;
  
  // ════════════════════════════════════════════
  // Divider & Border
  // ════════════════════════════════════════════
  
  /// Standard divider thickness
  static const double dividerThickness = 1.0;
  
  /// Border width
  static const double borderWidth = 1.0;
  
  /// Thick border width
  static const double borderWidthThick = 2.0;
  
  // ════════════════════════════════════════════
  // Shadow & Blur
  // ════════════════════════════════════════════
  
  /// Standard shadow blur radius (from design: 12px)
  static const double shadowBlur = 12.0;
  
  /// Shadow offset Y (from design: 4px)
  static const double shadowOffsetY = 4.0;
  
  /// Shadow offset X
  static const double shadowOffsetX = 0.0;
  
  // ════════════════════════════════════════════
  // Word Card Specific
  // ════════════════════════════════════════════
  
  /// Word list item height
  static const double wordItemHeight = 100.0;
  
  /// Flip card height (review screen)
  static const double flipCardHeight = 400.0;
  
  /// Flip card width ratio (relative to screen width)
  static const double flipCardWidthRatio = 0.85;
  
  // ════════════════════════════════════════════
  // Progress Indicators
  // ════════════════════════════════════════════
  
  /// Progress bar height
  static const double progressBarHeight = 8.0;
  
  /// Circular progress indicator size
  static const double progressIndicatorSize = 40.0;
  
  // ════════════════════════════════════════════
  // Animation Durations (milliseconds)
  // ════════════════════════════════════════════
  
  /// Fast animation (200ms)
  static const int animationFast = 200;
  
  /// Standard animation (300ms)
  static const int animationStandard = 300;
  
  /// Slow animation (500ms)
  static const int animationSlow = 500;
  
  // ════════════════════════════════════════════
  // Helper Methods
  // ════════════════════════════════════════════
  
  /// Get spacing based on multiplier
  /// 
  /// Example:
  /// ```dart
  /// final customSpace = AppDimensions.spacing(1.5); // 12.0
  /// ```
  static double spacing(double multiplier) {
    return baseUnit * multiplier;
  }
  
  /// Get padding EdgeInsets for all sides
  static const allPadding = spaceL;
  
  /// Get horizontal padding only
  static const horizontalPadding = spaceL;
  
  /// Get vertical padding only
  static const verticalPadding = spaceM;
}