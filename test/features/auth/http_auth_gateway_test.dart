import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landed/features/auth/data/http_auth_gateway.dart';
import 'package:landed/features/auth/domain/auth.dart';

class _RecordingAdapter implements HttpClientAdapter {
  _RecordingAdapter(this._handler);

  final Future<ResponseBody> Function(RequestOptions options) _handler;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    requests.add(options);
    return _handler(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _jsonResponse(Map<String, dynamic> body, int statusCode) {
  return ResponseBody.fromString(
    jsonEncode(body),
    statusCode,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );
}

void main() {
  test('login posts OAuth2 form to /auth/token and parses tokens', () async {
    final adapter = _RecordingAdapter((options) async {
      return _jsonResponse({
        'access_token': 'acc-1',
        'refresh_token': 'ref-1',
        'token_type': 'bearer',
        'expires_in': 900,
      }, 200);
    });
    final dio = Dio(BaseOptions(baseUrl: 'http://api.test'))
      ..httpClientAdapter = adapter;

    final tokens = await HttpAuthGateway(
      dio,
    ).login(email: 'me@example.com', password: 'secret');

    expect(tokens.accessToken, 'acc-1');
    expect(tokens.refreshToken, 'ref-1');
    expect(adapter.requests, hasLength(1));
    final request = adapter.requests.single;
    expect(request.method, 'POST');
    expect(request.path, '/auth/token');
    expect(request.contentType, Headers.formUrlEncodedContentType);
    expect(request.data, {'username': 'me@example.com', 'password': 'secret'});
  });

  test('login maps 401 to InvalidCredentials', () async {
    final adapter = _RecordingAdapter(
      (_) async => _jsonResponse({'detail': 'Invalid credentials'}, 401),
    );
    final dio = Dio(BaseOptions(baseUrl: 'http://api.test'))
      ..httpClientAdapter = adapter;

    await expectLater(
      HttpAuthGateway(dio).login(email: 'me@example.com', password: 'wrong'),
      throwsA(isA<InvalidCredentials>()),
    );
  });

  test('login maps connection errors to NetworkFailure', () async {
    final adapter = _RecordingAdapter((options) async {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'offline',
      );
    });
    final dio = Dio(BaseOptions(baseUrl: 'http://api.test'))
      ..httpClientAdapter = adapter;

    await expectLater(
      HttpAuthGateway(dio).login(email: 'me@example.com', password: 'secret'),
      throwsA(isA<NetworkFailure>()),
    );
  });

  test(
    'refresh posts JSON to /auth/refresh and parses rotated tokens',
    () async {
      final adapter = _RecordingAdapter((options) async {
        return _jsonResponse({
          'access_token': 'acc-2',
          'refresh_token': 'ref-2',
          'token_type': 'bearer',
          'expires_in': 900,
        }, 200);
      });
      final dio = Dio(BaseOptions(baseUrl: 'http://api.test'))
        ..httpClientAdapter = adapter;

      final tokens = await HttpAuthGateway(dio).refresh('ref-1');

      expect(tokens.accessToken, 'acc-2');
      expect(tokens.refreshToken, 'ref-2');
      final request = adapter.requests.single;
      expect(request.method, 'POST');
      expect(request.path, '/auth/refresh');
      expect(request.data, {'refresh_token': 'ref-1'});
    },
  );

  test('refresh maps 401 to SessionExpired', () async {
    final adapter = _RecordingAdapter(
      (_) async => _jsonResponse({'detail': 'Invalid refresh token'}, 401),
    );
    final dio = Dio(BaseOptions(baseUrl: 'http://api.test'))
      ..httpClientAdapter = adapter;

    await expectLater(
      HttpAuthGateway(dio).refresh('ref-1'),
      throwsA(isA<SessionExpired>()),
    );
  });

  test(
    'logout posts JSON to /auth/logout and ignores network errors',
    () async {
      final adapter = _RecordingAdapter((options) async {
        throw DioException.connectionError(
          requestOptions: options,
          reason: 'offline',
        );
      });
      final dio = Dio(BaseOptions(baseUrl: 'http://api.test'))
        ..httpClientAdapter = adapter;

      await expectLater(HttpAuthGateway(dio).logout('ref-1'), completes);
      final request = adapter.requests.single;
      expect(request.method, 'POST');
      expect(request.path, '/auth/logout');
      expect(request.data, {'refresh_token': 'ref-1'});
    },
  );
}
