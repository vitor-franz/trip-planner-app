import 'package:flutter/material.dart';

/// Font family of the app, set as the default of both themes.
const appFontFamily = 'Figtree';

/// Light theme for the application ("Plataforma": white, warm gray and an
/// orange accent).
///
/// [ColorScheme.secondary] is the dark fill of selected options;
/// [ColorScheme.surfaceContainer] is the support color of cards and groups.
/// [ColorScheme.tertiary] repeats it only because the screens not redesigned
/// yet use it as their card color.
final lightTheme = _buildTheme(
  const ColorScheme.light(
    primary: Color(0xFFE8502F),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFF222222),
    onSecondary: Color(0xFFFFFFFF),
    tertiary: Color(0xFFF5F3EF),
    onTertiary: Color(0xFF222222),
    error: Color(0xFFB3261E),
    onError: Color(0xFFFFFFFF),
    surface: Color(0xFFFFFFFF),
    onSurface: Color(0xFF222222),
    onSurfaceVariant: Color(0xFF66625C),
    surfaceContainer: Color(0xFFF5F3EF),
    outline: Color(0xFFC9C2B6),
    outlineVariant: Color(0xFFE9E5DE),
  ),
);

/// Dark theme for the application. It still has the colors from before the
/// redesign, which only covers the light theme for now.
final darkTheme = _buildTheme(
  const ColorScheme.dark(
    primary: Color(0xFFD2B48C),
    secondary: Color(0xFFFFA07A),
    tertiary: Color(0xFF2E2A27),
    surface: Color(0xFF1B1A17),
    onSurfaceVariant: Color(0xFFA8A29A),
    surfaceContainer: Color(0xFF2E2A27),
    outline: Color(0xFF57514A),
    outlineVariant: Color(0xFF3A3631),
  ),
);

/// Builds a theme with the given colors. Everything else, such as fonts and text
/// styles, is the same in the light and dark themes.
ThemeData _buildTheme(ColorScheme colorScheme) {
  return ThemeData(
    brightness: colorScheme.brightness,
    fontFamily: appFontFamily,
    scaffoldBackgroundColor: colorScheme.surface,
    colorScheme: colorScheme,
    textTheme: _textTheme,
  );
}

/// Text styles of the app. Styles not listed here keep Material's defaults.
const _textTheme = TextTheme(
  // The name of the trip, on its own screen.
  displayMedium: TextStyle(
    fontSize: 44,
    fontWeight: FontWeight.w800,
    height: 1,
    letterSpacing: 0,
  ),
  // The home's title and the countdown of days.
  displaySmall: TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w800,
    height: 1.08,
    letterSpacing: 0,
  ),
  // Title of the screens.
  headlineMedium: TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w800,
    height: 1.1,
    letterSpacing: 0,
  ),
  // The name of a trip, on a card.
  headlineSmall: TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w800,
    height: 1.1,
    letterSpacing: 0,
  ),
  // Title of the sections and text of the main buttons.
  titleLarge: TextStyle(
    fontSize: 19,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: 0,
  ),
  // The name of an item in a list.
  titleMedium: TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: 0,
  ),
  // Field labels, chips and text links.
  titleSmall: TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: 0,
  ),
  // Text typed in the fields.
  bodyLarge: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.2,
    letterSpacing: 0,
  ),
  bodyMedium: TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    height: 1.2,
    letterSpacing: 0,
  ),
  bodySmall: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.2,
    letterSpacing: 0,
  ),
  // Text of the secondary buttons.
  labelLarge: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: 0,
  ),
  // Text under an icon, such as the transport options.
  labelMedium: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: 0,
  ),
  // Text of the bottom navigation.
  labelSmall: TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: 0,
  ),
);
