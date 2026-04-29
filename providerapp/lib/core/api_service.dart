import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/api_response.dart';

class ApiService {
  final String baseUrl;
  final http.Client client;

  ApiService({required this.baseUrl, http.Client? client})
      : client = client ?? http.Client();

  Future<ApiResponse> sendTextToBackend(String text) async {
    try {
      final response = await client.post(
        Uri.parse('$baseUrl/process_text'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'text': text}),
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        return ApiResponse.fromJson(jsonResponse);
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load data with error: $e');
    }
  }
}