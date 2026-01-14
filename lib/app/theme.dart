import 'package:flutter/material.dart';

/// App theme configuration for Study Companion.
///
/// Why custom theming matters in healthcare apps:
/// - Calming colors reduce anxiety (important for patients)
/// - Good contrast improves accessibility
/// - Consistent styling builds trust
///
/// We use Material 3 design system with healthcare-appropriate colors.
class AppTheme {
  // ===========================================================================
  // Color Palette
  // ===========================================================================
  // Healthcare apps typically use:
  // - Blue: Trust, reliability, calmness
  // - Teal/Green: Health, wellness, growth
  // - Soft colors: Less alarming than bright/harsh colors

  /// Primary color - Calming blue for trust and reliability
  static const Color primaryColor = Color(0xFF1565C0);

  /// Secondary color - Teal for health and wellness
  static const Color secondaryColor = Color(0xFF00897B);

  /// Error color - Softer red (less alarming)
  static const Color errorColor = Color(0xFFD32F2F);

  /// Background color - Warm off-white
  static const Color backgroundColor = Color(0xFFFAFAFA);

  /// Surface color - Pure white for cards
  static const Color surfaceColor = Color(0xFFFFFFFF);

  // ===========================================================================
  // Light Theme
  // ===========================================================================

  /// The light theme configuration.
  ///
  /// This defines how all Material widgets look by default.
  static ThemeData get lightTheme {
    return ThemeData(
      // Use Material 3 design
      useMaterial3: true,

      // Color scheme
      colorScheme: const ColorScheme.light(
        primary: primaryColor,
        secondary: secondaryColor,
        error: errorColor,
        surface: surfaceColor,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onError: Colors.white,
      ),

      // Background color
      scaffoldBackgroundColor: backgroundColor,

      // AppBar theme - the top bar of most screens
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),

      // Card theme - for grouping related content
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.symmetric(vertical: 8),
      ),

      // Button theme - 48dp minimum for accessibility
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(88, 48),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),

      // Text theme with readable sizes
      textTheme: const TextTheme(
        headlineLarge: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        headlineSmall: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        bodyLarge: TextStyle(fontSize: 16),
        bodyMedium: TextStyle(fontSize: 14),
        bodySmall: TextStyle(fontSize: 12),
      ),
    );
  }
}
