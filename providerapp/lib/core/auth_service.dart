import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import 'app_config.dart';

class AuthService {
  final http.Client client;

  AuthService({http.Client? client}) : client = client ?? http.Client();

  Future<User> register(
      {required String username,
        required String faceData,
        required String voiceData}) async {
    try {
      final response = await client.post(
        Uri.parse('${AppConfig.baseUrl}/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'face_data': faceData,
          'voice_data': voiceData,
        }),
      );

      if (response.statusCode == 201) {
        final jsonResponse = jsonDecode(response.body);
        return User.fromJson(jsonResponse);
      } else {
        throw Exception(
            'Failed to register user with status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to register user with error: $e');
    }
  }

  Future<User> login(
      {required String faceData, required String voiceData}) async {
    try {
      final response = await client.post(
        Uri.parse('${AppConfig.baseUrl}/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'face_data': faceData,
          'voice_data': voiceData,
        }),
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        return User.fromJson(jsonResponse);
      } else {
        throw Exception(
            'Failed to login user with status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to login user with error : $e');
    }
  }
}