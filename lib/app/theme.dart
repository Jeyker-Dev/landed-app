import 'package:flutter/material.dart';

/// "Torre de control" tokens from docs/areas/stitch-design.md (dark mode).
///
/// These hex values are the source of truth; Stitch's derived Material 3
/// tokens (for example primary #61F9B1) must not be used.
abstract final class TowerColors {
  static const primary = Color(0xFF3DDC97);
  static const onPrimary = Color(0xFF0B1220);
  static const background = Color(0xFF0B1220);
  static const surface = Color(0xFF131C2E);
  static const surfaceHigh = Color(0xFF1C2740);
  static const onSurface = Color(0xFFE8EEF7);
  static const onSurfaceMuted = Color(0xFF9AA8BF);
  static const outline = Color(0xFF253250);
  static const outlineControl = Color(0xFF6B7A94);
  static const warning = Color(0xFFFFB547);

  static const statusSaved = Color(0xFF9AA8BF);
  static const statusApplied = Color(0xFF5AA9FF);
  static const statusInFlight = Color(0xFF8B9CFF);
  static const statusInterview = Color(0xFFFFB547);
  static const statusOffer = Color(0xFF3DDC97);
  static const statusDiverted = Color(0xFFF07178);
}

/// Typography roles from docs/areas/stitch-design.md.
///
/// The IBM Plex font files are not bundled yet, so Flutter falls back to the
/// platform font until they are added as assets.
abstract final class TowerText {
  static const sansFamily = 'IBM Plex Sans';
  static const monoFamily = 'IBM Plex Mono';

  /// Scores and counters.
  static const display = TextStyle(
    fontFamily: monoFamily,
    fontSize: 32,
    height: 40 / 32,
    fontWeight: FontWeight.w600,
  );

  /// Board data: application status, dates and codes (uppercase status).
  static const board = TextStyle(
    fontFamily: monoFamily,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w500,
  );
}

TextTheme _towerTextTheme() {
  TextStyle sans(double size, double lineHeight, FontWeight weight) =>
      TextStyle(
        fontFamily: TowerText.sansFamily,
        fontSize: size,
        height: lineHeight / size,
        fontWeight: weight,
        color: TowerColors.onSurface,
      );

  final headline = sans(24, 32, FontWeight.w600);
  final title = sans(20, 28, FontWeight.w600);
  final body = sans(16, 24, FontWeight.w400);
  final bodySmall = sans(14, 20, FontWeight.w400);
  final label = sans(12, 16, FontWeight.w500);

  return TextTheme(
    displayLarge: TowerText.display.copyWith(color: TowerColors.onSurface),
    displayMedium: TowerText.display.copyWith(color: TowerColors.onSurface),
    displaySmall: TowerText.display.copyWith(color: TowerColors.onSurface),
    headlineLarge: headline,
    headlineMedium: headline,
    headlineSmall: headline,
    titleLarge: title,
    titleMedium: sans(16, 24, FontWeight.w600),
    titleSmall: sans(14, 20, FontWeight.w600),
    bodyLarge: body,
    bodyMedium: bodySmall,
    bodySmall: label.copyWith(
      fontWeight: FontWeight.w400,
      color: TowerColors.onSurfaceMuted,
    ),
    labelLarge: sans(14, 20, FontWeight.w600),
    labelMedium: label,
    labelSmall: label,
  );
}

ThemeData buildTowerTheme() {
  const scheme = ColorScheme.dark(
    primary: TowerColors.primary,
    onPrimary: TowerColors.onPrimary,
    surface: TowerColors.background,
    onSurface: TowerColors.onSurface,
    onSurfaceVariant: TowerColors.onSurfaceMuted,
    surfaceContainer: TowerColors.surface,
    surfaceContainerHigh: TowerColors.surfaceHigh,
    outline: TowerColors.outlineControl,
    outlineVariant: TowerColors.outline,
    error: TowerColors.statusDiverted,
  );
  final inputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: const BorderSide(color: TowerColors.outlineControl),
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: TowerColors.background,
    fontFamily: TowerText.sansFamily,
    textTheme: _towerTextTheme(),
    cardTheme: CardThemeData(
      color: TowerColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: TowerColors.surface,
      border: inputBorder,
      enabledBorder: inputBorder,
      focusedBorder: inputBorder.copyWith(
        borderSide: const BorderSide(color: TowerColors.primary, width: 2),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(48),
        shape: const StadiumBorder(),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(48),
        shape: const StadiumBorder(),
        foregroundColor: TowerColors.onSurface,
        side: const BorderSide(color: TowerColors.outlineControl),
      ),
    ),
    chipTheme: const ChipThemeData(
      backgroundColor: TowerColors.surfaceHigh,
      side: BorderSide.none,
      shape: StadiumBorder(),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: TowerColors.surface,
      indicatorColor: TowerColors.primary.withValues(alpha: 0.16),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          color: states.contains(WidgetState.selected)
              ? TowerColors.primary
              : TowerColors.onSurfaceMuted,
        ),
      ),
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: states.contains(WidgetState.selected)
              ? TowerColors.primary
              : TowerColors.onSurfaceMuted,
        ),
      ),
    ),
    dividerTheme: const DividerThemeData(color: TowerColors.outline),
  );
}
