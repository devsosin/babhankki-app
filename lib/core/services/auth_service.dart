import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import '../models/auth/signup_request.dart';
import '../models/auth/signup_response.dart';

class AuthService {
  final http.Client _client;

  AuthService({http.Client? client}) : _client = client ?? http.Client();

  Future<SignupResponse> signup(SignupRequest request) async {
    try {
      final response = await _client.post(
        Uri.parse('${ApiConstants.baseUrl}${ApiConstants.signup}'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode(request.toJson()),
      );

      if (response.statusCode == 200) {
        return SignupResponse.fromJson(json.decode(response.body));
      } else if (response.statusCode == 400) {
        final error = json.decode(response.body);
        throw Exception(error['errormessage']);
      } else if (response.statusCode == 500) {
        throw Exception('Unexpected error');
      } else {
        throw Exception('Failed to signup');
      }
    } catch (e) {
      throw Exception('Failed to connect to server: $e');
    }
  }
}
