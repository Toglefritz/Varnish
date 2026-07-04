part of '../app.dart';

/// Provides theme configuration for the application.
///
/// The visual language uses a warm neutral palette with card-based layouts. Cards have thin borders and elevated
/// shadows to create depth. The background is a light warm grey in light mode and a dark grey in dark mode. The bottom
/// navigation bar uses rounded rectangular indicators.
class _AppTheme {
  /// The primary seed color used for generating the color scheme.
  static const Color _seedColor = Color(0xFF212121);

  /// Softened text color for light mode.
  ///
  /// A medium-dark grey that reduces visual weight compared to near-black while maintaining comfortable contrast
  /// against warm light backgrounds.
  static const Color _lightTextColor = Color(0xFF3D3D3D);

  /// Softened button background for light mode.
  static const Color _lightButtonColor = Color(0xFF3D3D3D);

  /// Light warm grey used as the scaffold background in light mode.
  static const Color _lightBackground = Color(0xFFF0EDE8);

  /// Surface color for cards in light mode.
  static const Color _lightCardSurface = Color(0xFFFAF8F5);

  /// Dark grey used as the scaffold background in dark mode.
  static const Color _darkBackground = Color(0xFF1C1C1E);

  /// Surface color for cards in dark mode.
  static const Color _darkCardSurface = Color(0xFF2C2C2E);

  /// Thin border color for cards in light mode.
  static const Color _lightBorderColor = Color(0xFFD6D3CE);

  /// Thin border color for cards in dark mode.
  static const Color _darkBorderColor = Color(0xFF3A3A3C);

  /// Card elevation used across the app to create subtle depth.
  static const double _cardElevation = 4.0;

  /// Border radius applied to cards throughout the app.
  static const double _cardBorderRadius = 12.0;

  /// Light theme configuration for the application.
  ///
  /// Uses a warm grey background with elevated bordered cards and a rounded rectangular navigation bar indicator.
  static ThemeData get lightTheme {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      surface: _lightCardSurface,
    );

    return ThemeData(
      colorScheme: colorScheme,
      useMaterial3: true,
      scaffoldBackgroundColor: _lightBackground,
      cardTheme: CardThemeData(
        elevation: _cardElevation,
        color: _lightCardSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_cardBorderRadius),
          side: const BorderSide(color: _lightBorderColor),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: _lightBackground,
        elevation: 0,
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        indicatorColor: _lightBorderColor,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              );
            }
            return const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
            );
          },
        ),
      ),
      textTheme: ThemeData.light().textTheme.apply(
            bodyColor: _lightTextColor,
            displayColor: _lightTextColor,
          ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _lightButtonColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_cardBorderRadius),
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: _lightButtonColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_cardBorderRadius),
          ),
        ),
      ),
      iconTheme: const IconThemeData(color: _lightTextColor),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_cardBorderRadius),
          borderSide: const BorderSide(color: _lightBorderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_cardBorderRadius),
          borderSide: const BorderSide(color: _lightBorderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_cardBorderRadius),
          borderSide: BorderSide(color: colorScheme.primary),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: _lightBackground,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
    );
  }

  /// Dark theme configuration for the application.
  ///
  /// Uses a dark grey background with elevated bordered cards and a rounded rectangular navigation bar indicator.
  static ThemeData get darkTheme {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      surface: _darkCardSurface,
      brightness: Brightness.dark,
    );

    return ThemeData(
      colorScheme: colorScheme,
      useMaterial3: true,
      scaffoldBackgroundColor: _darkBackground,
      cardTheme: CardThemeData(
        elevation: _cardElevation,
        color: _darkCardSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_cardBorderRadius),
          side: const BorderSide(color: _darkBorderColor),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: _darkBackground,
        elevation: 0,
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        indicatorColor: _darkBorderColor,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              );
            }
            return const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
            );
          },
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_cardBorderRadius),
          borderSide: const BorderSide(color: _darkBorderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_cardBorderRadius),
          borderSide: const BorderSide(color: _darkBorderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_cardBorderRadius),
          borderSide: BorderSide(color: colorScheme.primary),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: _darkBackground,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
    );
  }
}
