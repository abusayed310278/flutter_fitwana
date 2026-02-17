import 'dart:io';
import 'package:dio/dio.dart';
import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:flutter/foundation.dart'; // For debugPrint

class HttpNetworkServiceOLD {
  static final HttpNetworkServiceOLD _instance = HttpNetworkServiceOLD._internal();
  factory HttpNetworkServiceOLD() => _instance;

  late Dio dio;

  HttpNetworkServiceOLD._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        responseType: ResponseType.json,
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await StorageService.instance.getAuthToken();

          if (token != null && token.isNotEmpty) {
            debugPrint("🟩 Attaching Bearer token: $token");
            options.headers["Authorization"] = "Bearer $token";
          }

          debugPrint("📤 [REQUEST] ${options.method} ${options.uri}");
          debugPrint("📦 Payload: ${options.data}");
          return handler.next(options);
        },
        onResponse: (response, handler) {
          debugPrint(
              "✅ [RESPONSE] ${response.statusCode} ${response.requestOptions.uri}");
          debugPrint("📨 Data: ${response.data}");
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          _handleDioError(e);
          return handler.next(e);
        },
      ),
    );
  }

  // --------------------------
  // 🔥 GLOBAL ERROR HANDLER
  // --------------------------
  static void _handleDioError(DioException e) {
    debugPrint("❌ [ERROR] DioException caught!");
    debugPrint("🔹 Type: ${e.type}");
    debugPrint("🔹 URL: ${e.requestOptions.uri}");
    debugPrint("🔹 Message: ${e.message}");

    if (e.response != null) {
      debugPrint("🔹 Status Code: ${e.response?.statusCode}");
      debugPrint("🔹 Response Data: ${e.response?.data}");
    }

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        debugPrint("⏰ Connection timeout while reaching server.");
        break;

      case DioExceptionType.sendTimeout:
        debugPrint("📡 Send timeout while sending data to server.");
        break;

      case DioExceptionType.receiveTimeout:
        debugPrint("📭 Receive timeout while waiting for response.");
        break;

      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        if (statusCode == 400) {
          debugPrint("⚠️ Bad Request: ${e.response?.data}");
        } else if (statusCode == 401) {
          debugPrint("🔒 Unauthorized (401): Token expired or invalid.");
        } else if (statusCode == 403) {
          debugPrint("🚫 Forbidden (403): Access denied.");
        } else if (statusCode == 404) {
          debugPrint("❓ Not Found (404): ${e.requestOptions.uri}");
        } else if (statusCode == 500) {
          debugPrint("💥 Server Error (500): ${e.response?.data}");
        } else {
          debugPrint("❗ Unexpected response: $statusCode");
        }
        break;

      case DioExceptionType.cancel:
        debugPrint("🛑 Request cancelled by user.");
        break;

      case DioExceptionType.connectionError:
        if (e.error is SocketException) {
          debugPrint("🌐 No Internet Connection detected.");
        } else {
          debugPrint("⚙️ Connection error: ${e.error}");
        }
        break;

      default:
        debugPrint("🤔 Unknown DioException: ${e.message}");
        break;
    }

    debugPrint("🧾 Stack Trace: ${e.stackTrace}");
  }

  // --------------------------
  // ✅ Example GET/POST helpers
  // --------------------------
  Future<Response> get(String path, {Map<String, dynamic>? query}) async {
    try {
      final res = await dio.get(path, queryParameters: query);
      return res;
    } on DioException catch (e) {
      _handleDioError(e);
      rethrow;
    } catch (e, s) {
      debugPrint("❌ Unknown GET error: $e");
      debugPrint("🧾 Stack Trace: $s");
      rethrow;
    }
  }

  Future<Response> post(String path, {dynamic data}) async {
    try {
      final res = await dio.post(path, data: data);
      return res;
    } on DioException catch (e) {
      _handleDioError(e);
      rethrow;
    } catch (e, s) {
      debugPrint("❌ Unknown POST error: $e");
      debugPrint("🧾 Stack Trace: $s");
      rethrow;
    }
  }
}
