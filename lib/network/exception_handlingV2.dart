import 'dart:convert';
import 'package:http/http.dart' as http;

class NetworkExceptionV2 implements Exception {
  final String message;
  final Map<String, dynamic>? fullResponse;

  NetworkExceptionV2(this.message, {this.fullResponse});

  @override
  String toString() => message;

  static dynamic handleResponse(http.Response response, {bool preferBackendMessage = true}) {
    final Map<String, dynamic>? responseBody = _tryParseJson(response.body);

    final backendMessage = responseBody?['message'];

    /// Support both:
    /// - Laravel style: {"errors": {"name": ["required"]}}
    /// - Custom API:    {"data": {...}}
    final backendErrors = responseBody?['errors'];
    final backendData = responseBody?['data'];

    /// Collect all actual error values (NOT keys)
    final List<String> errorMessages = [];

    // Handle "errors" block (Laravel)
    if (backendErrors is Map<String, dynamic>) {
      backendErrors.forEach((key, value) {
        if (value is List) {
          errorMessages.addAll(value.map((e) => "$e")); // only value
        } else {
          errorMessages.add("$value"); // only value
        }
      });
    }

    // Handle "data" block (your old format)
    if (backendData is Map<String, dynamic>) {
      backendData.forEach((key, value) {
        if (value is List) {
          errorMessages.addAll(value.map((e) => "$e")); // only value
        } else {
          errorMessages.add("$value");
        }
      });
    }

    final combinedErrors =
    errorMessages.isNotEmpty ? errorMessages.join("\n") : "";

    switch (response.statusCode) {
      case 200:
      case 201:
        return response;

      default:
        throw NetworkExceptionV2(
          preferBackendMessage && (combinedErrors.isNotEmpty || backendMessage != null)
              ? (combinedErrors.isNotEmpty ? combinedErrors : backendMessage!)
              : "Error: ${response.statusCode} ${response.reasonPhrase}",
          fullResponse: responseBody,
        );
    }
  }

  static Map<String, dynamic>? _tryParseJson(String source) {
    try {
      return jsonDecode(source);
    } catch (_) {
      return null;
    }
  }
}
