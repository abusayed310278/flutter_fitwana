import 'package:http/http.dart' as http;
///```dart
///'Content-Type': 'application/json',
///'Authorization': 'Bearer $token',
///```
abstract class NetworkService {
  Future<dynamic> get(
      String url, {
        Map<String, String>? headers,
        bool showSnackbarOnError,
        bool showSnackbarOnSuccess,
        bool showLoader,
      });

  Future<dynamic> post(
      String url, {
        Map<String, String>? headers,
        dynamic body,
        bool showSnackbarOnError,
        bool showSnackbarOnSuccess,
        bool showLoader,
      });
  Future<dynamic> multiPartRequest(
      String url, {
        Map<String, String>? headers,
        http.MultipartRequest? requestBody,
        bool showSnackbarOnError,
        bool showSnackbarOnSuccess,
        bool showLoader,
      });

  Future<dynamic> put(
      String url, {
        Map<String, String>? headers,
        dynamic body,
        bool showSnackbarOnError,
        bool showSnackbarOnSuccess,
        bool showLoader,
      });

  Future<dynamic> delete(
      String url, {
        Map<String, String>? headers,
        bool showSnackbarOnError,
        bool showSnackbarOnSuccess,
        bool showLoader,
      });

  Future<dynamic> uploadMultipartRequest(
      String url, {
        Map<String, String>? headers,
        Map<String, String>? fields,
        List<http.MultipartFile>? files,
        bool showSnackbarOnError,
        bool showSnackbarOnSuccess,
        bool showLoader,
      });
}
