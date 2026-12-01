/// Authenticated user's profile and inbound forwarding address.
class UserProfile {
  const UserProfile({required this.email, required this.inboundEmail});

  final String email;
  final String inboundEmail;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserProfile &&
          runtimeType == other.runtimeType &&
          email == other.email &&
          inboundEmail == other.inboundEmail;

  @override
  int get hashCode => Object.hash(email, inboundEmail);
}

/// Fetches the signed-in user's profile from the API.
abstract interface class ProfileGateway {
  Future<UserProfile> fetchProfile();
}
