import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landed/app/app.dart';
import 'package:landed/app/theme.dart';
import 'package:landed/core/network/providers.dart';
import 'package:landed/features/auth/domain/auth.dart';
import 'package:landed/features/auth/presentation/auth_controller.dart';
import 'package:landed/features/profile/presentation/profile_provider.dart';

import '../../fakes.dart';

class _UnauthorizedAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    return ResponseBody.fromString(
      jsonEncode({'detail': 'Unauthorized'}),
      401,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late InMemoryTokenStore store;
  late FakeAuthGateway gateway;
  late FakeProfileGateway profileGateway;

  Future<ProviderContainer> pumpApp(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          tokenStoreProvider.overrideWithValue(store),
          authGatewayProvider.overrideWithValue(gateway),
          profileGatewayProvider.overrideWithValue(profileGateway),
        ],
        child: const LandedApp(),
      ),
    );
    return ProviderScope.containerOf(tester.element(find.byType(LandedApp)));
  }

  Future<void> submit(
    WidgetTester tester,
    String email,
    String password,
  ) async {
    await tester.enterText(find.widgetWithText(TextField, 'Email'), email);
    await tester.enterText(
      find.widgetWithText(TextField, 'Contraseña'),
      password,
    );
    await tester.tap(find.text('Iniciar sesión'));
    await tester.pumpAndSettle();
  }

  setUp(() {
    store = InMemoryTokenStore();
    gateway = FakeAuthGateway();
    profileGateway = FakeProfileGateway();
  });

  testWidgets('shows splash while session is being read', (tester) async {
    store.readGate = Completer<void>();

    await pumpApp(tester);
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Iniciar sesión'), findsNothing);

    store.readGate!.complete();
    await tester.pumpAndSettle();
    expect(find.text('Iniciar sesión'), findsOneWidget);
  });

  testWidgets('signed out users land on the login screen with Tower styling', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.pumpAndSettle();

    expect(find.text('Landed'), findsOneWidget);
    expect(find.text('Stop searching. Start landing.'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Email'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Contraseña'), findsOneWidget);
    expect(find.text('Iniciar sesión'), findsOneWidget);
    expect(find.byType(SingleChildScrollView), findsOneWidget);

    final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
    expect(
      scaffold.backgroundColor ??
          Theme.of(
            tester.element(find.byType(Scaffold)),
          ).scaffoldBackgroundColor,
      TowerColors.background,
    );

    final tagline = tester.widget<Text>(
      find.text('Stop searching. Start landing.'),
    );
    expect(tagline.style?.color, TowerColors.onSurfaceMuted);

    final buttonSize = tester.getSize(find.byType(FilledButton));
    expect(buttonSize.height, greaterThanOrEqualTo(48));

    for (final widget in tester.widgetList<Text>(find.byType(Text))) {
      final fontSize = widget.style?.fontSize;
      if (fontSize != null) {
        expect(fontSize, greaterThanOrEqualTo(12));
      }
    }
  });

  testWidgets('a valid login saves tokens and opens the Feed home screen', (
    tester,
  ) async {
    final container = await pumpApp(tester);
    await tester.pumpAndSettle();

    await submit(tester, 'me@example.com', 'secret');

    expect(store.tokens?.accessToken, 'access-1');
    expect(store.tokens?.refreshToken, 'refresh-1');
    expect(container.read(authControllerProvider).value, AuthStatus.signedIn);
    expect(find.text('Feed'), findsOneWidget);
    expect(find.text('Your forwarding address'), findsOneWidget);
    expect(find.text('jeyker.8f3k2q0x1m@in.landed.local'), findsOneWidget);
    expect(find.text('Cerrar sesión'), findsOneWidget);
  });

  testWidgets('shows loading state while submitting login', (tester) async {
    gateway.loginGate = Completer<void>();
    await pumpApp(tester);
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Email'),
      'me@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Contraseña'),
      'secret',
    );
    await tester.tap(find.text('Iniciar sesión'));
    await tester.pump();

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
    expect(find.text('Iniciando sesión…'), findsOneWidget);

    gateway.loginGate!.complete();
    await tester.pumpAndSettle();
    expect(find.text('Feed'), findsOneWidget);
  });

  testWidgets(
    'wrong credentials show error, save no tokens and stay on login',
    (tester) async {
      gateway.loginFailure = const InvalidCredentials();
      await pumpApp(tester);
      await tester.pumpAndSettle();

      await submit(tester, 'me@example.com', 'wrong');

      expect(find.text('Email o contraseña incorrectos.'), findsOneWidget);
      expect(find.text('Iniciar sesión'), findsOneWidget);
      expect(store.tokens, isNull);
    },
  );

  testWidgets('network failure shows connection error and stays on login', (
    tester,
  ) async {
    gateway.loginFailure = const NetworkFailure();
    await pumpApp(tester);
    await tester.pumpAndSettle();

    await submit(tester, 'me@example.com', 'secret');

    expect(
      find.text('No pudimos conectar con el servidor. Probá de nuevo.'),
      findsOneWidget,
    );
    expect(find.text('Iniciar sesión'), findsOneWidget);
    expect(store.tokens, isNull);
  });

  testWidgets('empty fields show validation error without calling the API', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.pumpAndSettle();

    await submit(tester, '', '');

    expect(find.text('Ingresa tu email y tu contraseña.'), findsOneWidget);
    expect(gateway.loginCalls, 0);
  });

  testWidgets('stored tokens go straight to Feed on startup', (tester) async {
    store.tokens = const AuthTokens(accessToken: 'a', refreshToken: 'r');
    await pumpApp(tester);
    await tester.pumpAndSettle();

    expect(find.text('Feed'), findsOneWidget);
    expect(find.text('Cerrar sesión'), findsOneWidget);
    expect(find.text('Iniciar sesión'), findsNothing);
  });

  testWidgets('failed refresh clears tokens and redirects back to login', (
    tester,
  ) async {
    store.tokens = const AuthTokens(accessToken: 'expired', refreshToken: 'r');
    gateway.refreshFailure = const SessionExpired();
    final container = await pumpApp(tester);
    await tester.pumpAndSettle();
    expect(find.text('Feed'), findsOneWidget);

    final dio = container.read(apiClientProvider)
      ..httpClientAdapter = _UnauthorizedAdapter();

    await tester.runAsync(() async {
      await expectLater(
        dio.get<dynamic>('/jobs'),
        throwsA(isA<DioException>()),
      );
    });
    await tester.pumpAndSettle();

    expect(store.tokens, isNull);
    expect(find.text('Iniciar sesión'), findsOneWidget);
  });

  testWidgets(
    'logging out revokes session, clears tokens and returns to login',
    (tester) async {
      store.tokens = const AuthTokens(accessToken: 'a', refreshToken: 'r');
      await pumpApp(tester);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Cerrar sesión'));
      await tester.pumpAndSettle();

      expect(gateway.loggedOut, ['r']);
      expect(store.tokens, isNull);
      expect(find.text('Iniciar sesión'), findsOneWidget);
    },
  );

  testWidgets('logging out still clears tokens and returns to login on error', (
    tester,
  ) async {
    store.tokens = const AuthTokens(accessToken: 'a', refreshToken: 'r');
    gateway.logoutFailure = const NetworkFailure();
    await pumpApp(tester);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Cerrar sesión'));
    await tester.pumpAndSettle();

    expect(gateway.loggedOut, ['r']);
    expect(store.tokens, isNull);
    expect(find.text('Iniciar sesión'), findsOneWidget);
  });
}
