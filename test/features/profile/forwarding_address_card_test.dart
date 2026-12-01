import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landed/app/theme.dart';
import 'package:landed/features/profile/presentation/forwarding_address_card.dart';
import 'package:landed/features/profile/presentation/profile_provider.dart';

import '../../fakes.dart';

void main() {
  late FakeProfileGateway gateway;

  Future<void> pumpCard(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [profileGatewayProvider.overrideWithValue(gateway)],
        child: MaterialApp(
          theme: buildTowerTheme(),
          home: const Scaffold(
            body: Padding(
              padding: EdgeInsets.all(16),
              child: ForwardingAddressCard(),
            ),
          ),
        ),
      ),
    );
  }

  setUp(() {
    gateway = FakeProfileGateway();
  });

  testWidgets('shows loading indicator while profile is loading', (
    tester,
  ) async {
    gateway.gate = Completer<void>();

    await pumpCard(tester);
    await tester.pump();

    expect(find.text('Your forwarding address'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('jeyker.8f3k2q0x1m@in.landed.local'), findsNothing);

    gateway.gate!.complete();
    await tester.pumpAndSettle();
  });

  testWidgets('displays selectable address in TowerText.board and helper text', (
    tester,
  ) async {
    await pumpCard(tester);
    await tester.pumpAndSettle();

    expect(find.text('Your forwarding address'), findsOneWidget);
    expect(find.text('jeyker.8f3k2q0x1m@in.landed.local'), findsOneWidget);
    expect(
      find.text(
        'Forward job application emails here and Landed will track them for you.',
      ),
      findsOneWidget,
    );

    final selectable = tester.widget<SelectableText>(
      find.byType(SelectableText),
    );
    expect(selectable.data, 'jeyker.8f3k2q0x1m@in.landed.local');
    expect(selectable.style?.fontFamily, TowerText.monoFamily);
    expect(selectable.style?.fontSize, TowerText.board.fontSize);
    expect(selectable.style?.fontWeight, TowerText.board.fontWeight);

    for (final widget in tester.widgetList<Text>(find.byType(Text))) {
      final fontSize = widget.style?.fontSize;
      if (fontSize != null) {
        expect(fontSize, greaterThanOrEqualTo(12));
      }
    }
  });

  testWidgets('copy button writes address to clipboard and shows SnackBar', (
    tester,
  ) async {
    String? copiedText;
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        final args = call.arguments as Map<dynamic, dynamic>;
        copiedText = args['text'] as String?;
      }
      return null;
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
    );

    await pumpCard(tester);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Copy address'));
    await tester.pumpAndSettle();

    expect(copiedText, 'jeyker.8f3k2q0x1m@in.landed.local');
    expect(find.text('Address copied'), findsOneWidget);
  });

  testWidgets('shows error state and Retry reloads the profile', (
    tester,
  ) async {
    gateway.failure = Exception('network error');

    await pumpCard(tester);
    await tester.pumpAndSettle();

    expect(find.text("Couldn't load your address"), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
    expect(find.text('jeyker.8f3k2q0x1m@in.landed.local'), findsNothing);

    gateway.failure = null;
    gateway.gate = Completer<void>();

    await tester.tap(find.text('Retry'));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    gateway.gate!.complete();
    await tester.pumpAndSettle();

    expect(gateway.calls, 2);
    expect(find.text('jeyker.8f3k2q0x1m@in.landed.local'), findsOneWidget);
    expect(find.text("Couldn't load your address"), findsNothing);
  });
}
