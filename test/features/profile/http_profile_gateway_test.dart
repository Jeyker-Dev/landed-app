import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landed/features/profile/data/http_profile_gateway.dart';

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
  test('fetchProfile requests GET /users/me and parses UserProfile', () async {
    final adapter = _RecordingAdapter((options) async {
      return _jsonResponse({
        'id': 'user-1',
        'email': 'jeyker@example.com',
        'inbound_email': 'jeyker.8f3k2q0x1m@in.landed.local',
      }, 200);
    });
    final dio = Dio(BaseOptions(baseUrl: 'http://api.test'))
      ..httpClientAdapter = adapter;

    final profile = await HttpProfileGateway(dio).fetchProfile();

    expect(profile.email, 'jeyker@example.com');
    expect(profile.inboundEmail, 'jeyker.8f3k2q0x1m@in.landed.local');
    expect(adapter.requests, hasLength(1));
    final request = adapter.requests.single;
    expect(request.method, 'GET');
    expect(request.path, '/users/me');
  });

  test('fetchProfile propagates DioException on request failure', () async {
    final adapter = _RecordingAdapter((options) async {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'offline',
      );
    });
    final dio = Dio(BaseOptions(baseUrl: 'http://api.test'))
      ..httpClientAdapter = adapter;

    await expectLater(
      HttpProfileGateway(dio).fetchProfile(),
      throwsA(isA<DioException>()),
    );
  });

  test('fetchProfile throws FormatException when fields are missing', () async {
    final adapter = _RecordingAdapter(
      (_) async => _jsonResponse({'email': 'jeyker@example.com'}, 200),
    );
    final dio = Dio(BaseOptions(baseUrl: 'http://api.test'))
      ..httpClientAdapter = adapter;

    await expectLater(
      HttpProfileGateway(dio).fetchProfile(),
      throwsA(isA<FormatException>()),
    );
  });
}
