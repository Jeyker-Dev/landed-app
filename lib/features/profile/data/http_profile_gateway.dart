import 'package:dio/dio.dart';

import '../domain/profile.dart';

/// [ProfileGateway] over the authenticated API `/users/me` endpoint.
class HttpProfileGateway implements ProfileGateway {
  HttpProfileGateway(this._dio);

  final Dio _dio;

  @override
  Future<UserProfile> fetchProfile() async {
    final response = await _dio.get<Map<String, dynamic>>('/users/me');
    final data = response.data;
    if (data == null ||
        data['email'] is! String ||
        data['inbound_email'] is! String) {
      throw const FormatException('Invalid profile response');
    }
    return UserProfile(
      email: data['email'] as String,
      inboundEmail: data['inbound_email'] as String,
    );
  }
}
