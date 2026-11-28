import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landed/app/app.dart';
import 'package:landed/app/theme.dart';

void main() {
  testWidgets('LandedApp shows the home screen with the Tower theme', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: LandedApp()));

    expect(find.text('Landed'), findsOneWidget);
    expect(find.text('Stop searching. Start landing.'), findsOneWidget);

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.title, 'Landed');
    expect(app.debugShowCheckedModeBanner, isFalse);
    expect(app.theme?.colorScheme.primary, TowerColors.primary);
    expect(app.themeMode, ThemeMode.dark);
  });
}
