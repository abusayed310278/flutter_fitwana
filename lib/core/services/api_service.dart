import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:get/get.dart' hide Response, FormData, MultipartFile;
import '../constants/api_constants.dart';
import '../models/api_response.dart';
import '../../services/storage_service.dart';

/// Base API service class using Dio for HTTP operations
/// Base API service class using Dio for HTTP operations
class ApiService {
  late Dio _dio;
  static ApiService? _instance;

  // Singleton pattern
  static ApiService get instance {
    _instance ??= ApiService._internal();
    return _instance!;
  }

  ApiService._internal() {
    _dio = Dio();
    _setupInterceptors();
  }

  void _setupInterceptors() {
    _dio.options = BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: Duration(milliseconds: ApiConstants.connectTimeout),
      receiveTimeout: Duration(milliseconds: ApiConstants.receiveTimeout),
      sendTimeout: Duration(milliseconds: ApiConstants.sendTimeout),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );

    if (Get.isLogEnable) {
      _dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: false,
        ),
      );
    }

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _getAuthToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (DioException error, ErrorInterceptorHandler handler) async {
          if (error.response?.statusCode == 401 &&
              !error.requestOptions.path.endsWith(ApiConstants.refreshToken)) {
            final newToken = await _refreshToken();
            if (newToken != null) {
              final options = error.requestOptions;
              options.headers['Authorization'] = 'Bearer $newToken';
              try {
                final response = await _dio.fetch(options);
                handler.resolve(response);
                return;
              } catch (_) {}
            }
            await _handleLogout();
          }
          handler.next(error);
        },
      ),
    );
  }

  /// GET request
  Future<ApiResponse<T>> get<T>(
      String endpoint, {
        Map<String, dynamic>? queryParameters,
        T Function(dynamic)? fromJson,
        bool useFullJson = false, // 🔹 NEW
      }) async {
    try {
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
      );
      return _handleResponse<T>(response, fromJson, useFullJson);
    } catch (e) {
      final apiEx = _handleError(e);
      return ApiResponse<T>.failure(
        message: apiEx.message,
        statusCode: apiEx.statusCode,
        errors: apiEx.errors,
      );
    }
  }

  /// POST request
  Future<ApiResponse<T>> post<T>(
      String endpoint, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        T Function(dynamic)? fromJson,
        bool useFullJson = false, // 🔹 NEW
      }) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );
      return _handleResponse<T>(response, fromJson, useFullJson);
    } catch (e) {
      final apiEx = _handleError(e);
      return ApiResponse<T>.failure(
        message: apiEx.message,
        statusCode: apiEx.statusCode,
        errors: apiEx.errors,
      );
    }
  }

  /// PUT request
  Future<ApiResponse<T>> put<T>(
      String endpoint, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        T Function(dynamic)? fromJson,
        bool useFullJson = false, // 🔹 NEW
      }) async {
    try {
      final response = await _dio.put(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );
      return _handleResponse<T>(response, fromJson, useFullJson);
    } catch (e) {
      final apiEx = _handleError(e);
      return ApiResponse<T>.failure(
        message: apiEx.message,
        statusCode: apiEx.statusCode,
        errors: apiEx.errors,
      );
    }
  }

  /// DELETE request
  Future<ApiResponse<T>> delete<T>(
      String endpoint, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        T Function(dynamic)? fromJson,
        bool useFullJson = false, // 🔹 NEW
      }) async {
    try {
      final response = await _dio.delete(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );
      return _handleResponse<T>(response, fromJson, useFullJson);
    } catch (e) {
      final apiEx = _handleError(e);
      return ApiResponse<T>.failure(
        message: apiEx.message,
        statusCode: apiEx.statusCode,
        errors: apiEx.errors,
      );
    }
  }

  /// Upload file using FormData
  Future<ApiResponse<T>> uploadFile<T>(
      String endpoint, {
        required String filePath,
        required String fieldName,
        Map<String, dynamic>? data,
        T Function(dynamic)? fromJson,
        void Function(int, int)? onSendProgress,
        bool useFullJson = false, // 🔹 NEW
      }) async {
    try {
      final formData = FormData.fromMap({
        fieldName: await MultipartFile.fromFile(filePath),
        if (data != null) ...data,
      });

      final response = await _dio.post(
        endpoint,
        data: formData,
        onSendProgress: onSendProgress,
      );
      return _handleResponse<T>(response, fromJson, useFullJson);
    } catch (e) {
      final apiEx = _handleError(e);
      return ApiResponse<T>.failure(
        message: apiEx.message,
        statusCode: apiEx.statusCode,
        errors: apiEx.errors,
      );
    }
  }

  /// Handle API response
  ApiResponse<T> _handleResponse<T>(
      Response response,
      T Function(dynamic)? fromJson,
      bool useFullJson,
      ) {
    if (response.statusCode != null &&
        response.statusCode! >= 200 &&
        response.statusCode! < 300) {
      return ApiResponse.fromJson(
        response.data, fromJson,
        useFullJson: useFullJson, // 🔹 pass flag
      );
    } else {
      return ApiResponse.failure(
        message: response.statusMessage ?? 'Unknown error',
        statusCode: response.statusCode,
      );
    }
  }

  /// Handle API errors
  ApiException _handleError(dynamic error) {
    if (error is DioException) {
      final resp = error.response;
      final statusCode = resp?.statusCode;
      final data = resp?.data;

      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return ApiException(
            message: 'Connection timeout. Please check your internet connection.',
            statusCode: statusCode,
          );

        case DioExceptionType.badResponse:
          String message = 'Server error occurred';
          dynamic errors;
          try {
            if (data is Map<String, dynamic>) {
              message = data['message']?.toString() ?? message;
              errors = data['errors'];
            } else if (data is String) {
              final parsed = jsonDecode(data);
              if (parsed is Map<String, dynamic>) {
                message = parsed['message']?.toString() ?? message;
                errors = parsed['errors'];
              } else {
                message = data;
              }
            } else {
              message = data?.toString() ?? message;
            }
          } catch (_) {
            message = data?.toString() ?? message;
          }
          return ApiException(
            message: message,
            statusCode: statusCode,
            errors: errors,
          );

        case DioExceptionType.cancel:
          return ApiException(message: 'Request was cancelled');

        case DioExceptionType.connectionError:
          return ApiException(
            message: 'No internet connection. Please check your network.',
          );

        default:
          return ApiException(
            message: error.message ?? 'An unexpected error occurred',
            statusCode: statusCode,
          );
      }
    }

    return ApiException(message: 'An unexpected error occurred');
  }

  Future<String?> _getAuthToken() async {
    return StorageService.instance.getAuthToken();
  }

  Future<String?> _refreshToken() async {
    try {
      final response = await _dio.post(
        ApiConstants.refreshToken,
        data: {'device_name': 'Flutter App'},
      );

      if (response.statusCode == 200) {
        final newToken = response.data['access_token'];
        await StorageService.instance.saveAuthToken(newToken);
        return newToken;
      } else {
        await StorageService.instance.clearAuthData();
      }
    } catch (_) {
      await StorageService.instance.clearAuthData();
    }
    return null;
  }

  Future<void> _handleLogout() async {
    await StorageService.instance.clearAuthData();
  }
}

