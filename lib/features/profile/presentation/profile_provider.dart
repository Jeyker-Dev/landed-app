import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/providers.dart';
import '../data/http_profile_gateway.dart';
import '../domain/profile.dart';

/// Gateway for user profile endpoints, backed by [apiClientProvider].
final profileGatewayProvider = Provider<ProfileGateway>(
  (ref) => HttpProfileGateway(ref.watch(apiClientProvider)),
);

/// Loads the signed-in user's profile, including their forwarding address.
///
/// Automatic Riverpod retries are disabled so the card surfaces errors
/// immediately and lets the user trigger a manual retry.
final userProfileProvider = FutureProvider.autoDispose<UserProfile>(
  (ref) => ref.watch(profileGatewayProvider).fetchProfile(),
  retry: (_, _) => null,
);
