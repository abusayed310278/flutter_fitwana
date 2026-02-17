import 'dart:convert';
import 'package:http/http.dart' as http;

class NetworkException implements Exception {
  final String message;
  NetworkException(this.message);

  @override
  String toString() => message;

  /// If `preferBackendMessage` is true, will use backend-provided message if available.
  static dynamic handleResponse(http.Response response, {bool preferBackendMessage = true}) {
    final Map<String, dynamic>? responseBody = _tryParseJson(response.body);
    final backendMessage = responseBody?['message'];

    switch (response.statusCode) {
      case 200:
      case 201:
        return response;
      case 400:
        throw NetworkException(preferBackendMessage && backendMessage != null
            ? backendMessage
            : "Bad Request: The request was unacceptable.");
      case 401:
        throw NetworkException(preferBackendMessage && backendMessage != null
            ? backendMessage
            : "Unauthorized: Access token is missing or invalid.");
      case 403:
        throw NetworkException(preferBackendMessage && backendMessage != null
            ? backendMessage
            : "Forbidden: You don't have permission to access this resource.");
      case 404:
        throw NetworkException(preferBackendMessage && backendMessage != null
            ? backendMessage
            : "Not Found: The requested resource could not be found.");
      case 408:
        throw NetworkException(preferBackendMessage && backendMessage != null
            ? backendMessage
            : "Request Timeout: The request timed out.");
      case 409:
        throw NetworkException(preferBackendMessage && backendMessage != null
            ? backendMessage
            : "Conflict: The request could not be completed due to a conflict.");
      case 429:
        throw NetworkException(preferBackendMessage && backendMessage != null
            ? backendMessage
            : "Too Many Requests: You're sending too many requests.");
      case 422:
        throw NetworkException(preferBackendMessage && backendMessage != null
            ? backendMessage
            : "Unprocessable Entity.");
      case 500:
        throw NetworkException(preferBackendMessage && backendMessage != null
            ? backendMessage
            : "Internal Server Error: Try again later.");
      case 502:
        throw NetworkException(preferBackendMessage && backendMessage != null
            ? backendMessage
            : "Bad Gateway: Invalid response from the upstream server.");
      case 503:
        throw NetworkException(preferBackendMessage && backendMessage != null
            ? backendMessage
            : "Service Unavailable: The server is currently unavailable.");
      case 504:
        throw NetworkException(preferBackendMessage && backendMessage != null
            ? backendMessage
            : "Gateway Timeout: The upstream server failed to respond.");
      default:
        throw NetworkException(preferBackendMessage && backendMessage != null
            ? backendMessage
            : "Unexpected Error: ${response.statusCode} ${response.reasonPhrase}");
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
