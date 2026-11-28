import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landed/app/theme.dart';

void main() {
  group('TowerColors match docs/areas/stitch-design.md (dark mode)', () {
    test('base palette', () {
      expect(TowerColors.primary, const Color(0xFF3DDC97));
      expect(TowerColors.onPrimary, const Color(0xFF0B1220));
      expect(TowerColors.background, const Color(0xFF0B1220));
      expect(TowerColors.surface, const Color(0xFF131C2E));
      expect(TowerColors.surfaceHigh, const Color(0xFF1C2740));
      expect(TowerColors.onSurface, const Color(0xFFE8EEF7));
      expect(TowerColors.onSurfaceMuted, const Color(0xFF9AA8BF));
      expect(TowerColors.outline, const Color(0xFF253250));
      expect(TowerColors.outlineControl, const Color(0xFF6B7A94));
      expect(TowerColors.warning, const Color(0xFFFFB547));
    });

    test('application status colors', () {
      expect(TowerColors.statusSaved, const Color(0xFF9AA8BF));
      expect(TowerColors.statusApplied, const Color(0xFF5AA9FF));
      expect(TowerColors.statusInFlight, const Color(0xFF8B9CFF));
      expect(TowerColors.statusInterview, const Color(0xFFFFB547));
      expect(TowerColors.statusOffer, const Color(0xFF3DDC97));
      expect(TowerColors.statusDiverted, const Color(0xFFF07178));
    });
  });

  group('buildTowerTheme', () {
    final theme = buildTowerTheme();

    test('is a dark Material 3 theme with the stitch-design hex values', () {
      expect(theme.useMaterial3, isTrue);
      expect(theme.brightness, Brightness.dark);
      expect(theme.scaffoldBackgroundColor, TowerColors.background);
      expect(theme.colorScheme.primary, TowerColors.primary);
      expect(theme.colorScheme.onPrimary, TowerColors.onPrimary);
      expect(theme.colorScheme.surface, TowerColors.background);
      expect(theme.colorScheme.surfaceContainer, TowerColors.surface);
      expect(theme.colorScheme.surfaceContainerHigh, TowerColors.surfaceHigh);
      expect(theme.colorScheme.onSurface, TowerColors.onSurface);
      expect(theme.colorScheme.onSurfaceVariant, TowerColors.onSurfaceMuted);
      expect(theme.colorScheme.outline, TowerColors.outlineControl);
      expect(theme.colorScheme.outlineVariant, TowerColors.outline);
    });

    test('type scale follows the design system and never goes below 12px', () {
      final text = theme.textTheme;
      expect(text.headlineSmall?.fontSize, 24);
      expect(text.titleLarge?.fontSize, 20);
      expect(text.bodyLarge?.fontSize, 16);
      expect(text.bodyMedium?.fontSize, 14);
      expect(text.labelMedium?.fontSize, 12);
      final sizes = [
        text.displayLarge,
        text.displayMedium,
        text.displaySmall,
        text.headlineLarge,
        text.headlineMedium,
        text.headlineSmall,
        text.titleLarge,
        text.titleMedium,
        text.titleSmall,
        text.bodyLarge,
        text.bodyMedium,
        text.bodySmall,
        text.labelLarge,
        text.labelMedium,
        text.labelSmall,
      ].map((style) => style?.fontSize);
      expect(sizes, everyElement(greaterThanOrEqualTo(12)));
    });

    test('board style is monospace, 12px and medium weight', () {
      final board = TowerText.board;
      expect(board.fontFamily, TowerText.monoFamily);
      expect(board.fontSize, 12);
      expect(board.fontWeight, FontWeight.w500);
    });
  });
}
