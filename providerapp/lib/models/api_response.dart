class ApiResponse {
  final String responseText;

  ApiResponse({required this.responseText});

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      responseText: json['response_text'] ?? '',
    );
  }
}