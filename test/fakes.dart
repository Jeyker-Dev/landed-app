import 'dart:async';

import 'package:landed/features/auth/domain/auth.dart';
import 'package:landed/features/profile/domain/profile.dart';

class InMemoryTokenStore implements TokenStore {
  InMemoryTokenStore([this.tokens]);

  AuthTokens? tokens;
  Completer<void>? readGate;

  @override
  Future<AuthTokens?> read() async {
    await readGate?.future;
    return tokens;
  }

  @override
  Future<void> save(AuthTokens tokens) async => this.tokens = tokens;

  @override
  Future<void> clear() async => tokens = null;
}

class FakeAuthGateway implements AuthGateway {
  AuthFailure? loginFailure;
  AuthFailure? refreshFailure;
  Object? logoutFailure;
  Completer<void>? loginGate;
  Completer<void>? refreshGate;
  int loginCalls = 0;
  int refreshCalls = 0;
  final List<({String email, String password})> loginRequests = [];
  final List<String> loggedOut = [];
  final List<String> refreshedWith = [];

  @override
  Future<AuthTokens> login({
    required String email,
    required String password,
  }) async {
    loginCalls++;
    loginRequests.add((email: email, password: password));
    await loginGate?.future;
    if (loginFailure != null) throw loginFailure!;
    return const AuthTokens(accessToken: 'access-1', refreshToken: 'refresh-1');
  }

  @override
  Future<AuthTokens> refresh(String refreshToken) async {
    refreshCalls++;
    refreshedWith.add(refreshToken);
    await refreshGate?.future;
    if (refreshFailure != null) throw refreshFailure!;
    return AuthTokens(
      accessToken: 'access-$refreshCalls-new',
      refreshToken: 'refresh-$refreshCalls-new',
    );
  }

  @override
  Future<void> logout(String refreshToken) async {
    loggedOut.add(refreshToken);
    if (logoutFailure != null) throw logoutFailure!;
  }
}

class FakeProfileGateway implements ProfileGateway {
  Completer<void>? gate;
  Object? failure;
  int calls = 0;
  UserProfile profile = const UserProfile(
    email: 'jeyker@example.com',
    inboundEmail: 'jeyker.8f3k2q0x1m@in.landed.local',
  );

  @override
  Future<UserProfile> fetchProfile() async {
    calls++;
    await gate?.future;
    if (failure != null) throw failure!;
    return profile;
  }
}
