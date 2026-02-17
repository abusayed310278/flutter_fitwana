import 'dart:convert';

import 'package:fitwnata_app/core/components/loading_utils.dart';
import 'package:fitwnata_app/network/exception_handlingV2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'abstract_network_service.dart';
import 'exception_handling.dart';
///``` dart
/// This is post method and make sure give token when you are doing
///   Future<bool> loginAPI(Map<String, dynamic> data) async {
///     final SharedPreferences pref = await SharedPreferences. getInstance();
///   final token = pref.get(PrefKey.authorization);
///
///     try {
///      final response = await httpNetworkService.post(
///         AppUrl.baseUrl + AppUrl.loginAPI,
///         body: data,
///          headers: {
///         'Content-Type': 'application/json',
///         'Authorization': 'Bearer $token',
///       },
///         showLoader: true,
///         showSnackbarOnError: true,
///         showSnackbarOnSuccess: true,
///       );
///
///       loginModel.value = LoginModel.fromJson(response);
///       await pref.setString(PrefKey.authorization, loginModel.value.token ?? '');
///       await loginModel.value.saveToPrefs(loginModel.value);
///       return true;
///     } catch (e, s) {
///       debugPrint('Login error: $e');
///       debugPrint('Stack trace: $s');
///       return false;
///     }
///   }
///   ```
///``` dart
///Future<bool> profileUpdateAPI(Map<String, String> data, File? path) async {
///   final SharedPreferences pref = await SharedPreferences.getInstance();
///   final token = pref.get(PrefKey.authorization);
///
///   try {
///     final List<http.MultipartFile> fileList = [];
///
///     // Check if file exists before uploading
///     if (path != null && path.path.trim().isNotEmpty) {
///       fileList.add(await http.MultipartFile.fromPath("profile_pic", path.path));
///     }
///
///     final response = await httpNetworkService.uploadMultipartRequest(
///       AppUrl.baseUrl + AppUrl.profileUpdateAPI,
///       headers: {
///         'Content-Type': 'application/json',
///         'Authorization': 'Bearer $token',
///       },
///       fields: data,
///       files: fileList.isNotEmpty ? fileList : null,
///       showLoader: true,
///       showSnackbarOnError: true,
///       showSnackbarOnSuccess: true,
///     );
///
///     print("what i got her");
///     return true;
///   } catch (e, s) {
///     debugPrint('Login error: $e');
///     debugPrint('Stack trace: $s');
///     return false;
///   }
/// }
///```
class HttpNetworkService implements NetworkService {

  @override
  Future<dynamic> get(String url,
      {Map<String, String>? headers,
        bool showSnackbarOnError = false,
        bool showSnackbarOnSuccess = false,
        bool showLoader = false}) async {
    try {
      if (showLoader) LoaderUtil.show();
      final response = await http.get(Uri.parse(url), headers: _buildHeaders(headers));
      final data = _handleResponse(response, showSnackbarOnSuccess);
      return data;
    } catch (e) {

      _handleError(e, showSnackbarOnError);
      rethrow;
    } finally {
      if (showLoader) LoaderUtil.hide();
    }
  }

  @override
  Future<dynamic> post(String url,
      {Map<String, String>? headers,
        dynamic body,
        bool showSnackbarOnError = false,
        bool showSnackbarOnSuccess = false,
        bool showLoader = false}) async {
    try {
      if (showLoader) LoaderUtil.show();
      final response = await http.post(
        Uri.parse(url),
        headers: _buildHeaders(headers),
        body: jsonEncode(body),
      );
      final data = _handleResponse(response, showSnackbarOnSuccess);
      return data;
    } catch (e,s) {
      print(e);
      print(s);


        _handleError(e, showSnackbarOnError);

      rethrow;
    } finally {
      if (showLoader) LoaderUtil.hide();
    }
  }
  @override
  Future<dynamic> multiPartRequest(
      String url, {
        Map<String, String>? headers,
        http.MultipartRequest? requestBody,
        bool showSnackbarOnError = false,
        bool showSnackbarOnSuccess = false,
        bool showLoader = false,
      }) async {
    try {
      if (showLoader) LoaderUtil.show();

      // Create a new multipart request if not provided
      final request = requestBody ?? http.MultipartRequest('POST', Uri.parse(url));

      // Add headers (like auth token)
      request.headers.addAll(_buildHeaders(headers));

      // Send request
      final streamedResponse = await request.send();

      // Convert streamed response to normal Response
      final response = await http.Response.fromStream(streamedResponse);

      // Handle API response
      final data = _handleResponse(response, showSnackbarOnSuccess);

      return data;
    } catch (e) {
      _handleError(e, showSnackbarOnError);
      rethrow;
    } finally {
      if (showLoader) LoaderUtil.hide();
    }
  }

  @override
  Future<dynamic> put(String url,
      {Map<String, String>? headers,
        dynamic body,
        bool showSnackbarOnError = false,
        bool showSnackbarOnSuccess = false,
        bool showLoader = false}) async {
    try {
      if (showLoader) LoaderUtil.show();
      final response = await http.put(
        Uri.parse(url),
        headers: _buildHeaders(headers),
        body: jsonEncode(body),
      );
      final data = _handleResponse(response, showSnackbarOnSuccess);
      return data;
    } catch (e) {

      _handleError(e, showSnackbarOnError);
      rethrow;
    } finally {
      if (showLoader) LoaderUtil.hide();
    }
  }

  @override
  Future<dynamic> delete(String url,
      {Map<String, String>? headers,
        bool showSnackbarOnError = false,
        bool showSnackbarOnSuccess = false,
        bool showLoader = false}) async {
    try {
      if (showLoader) LoaderUtil.show();
      final response = await http.delete(Uri.parse(url), headers: headers);
      final data = _handleResponse(response, showSnackbarOnSuccess);
      return data;
    } catch (e) {

      _handleError(e, showSnackbarOnError);
      rethrow;
    } finally {
      if (showLoader) LoaderUtil.hide();
    }
  }

  @override
  Future<dynamic> uploadMultipartRequest(
      String url, {
        Map<String, String>? headers,
        Map<String, String>? fields,
        List<http.MultipartFile>? files,
        bool showSnackbarOnError = false,
        bool showSnackbarOnSuccess = false,
        bool showLoader = false,
      }) async {
    try {
      if (showLoader) LoaderUtil.show();
      final uri = Uri.parse(url);
      final request = http.MultipartRequest('POST', uri);

      if (headers != null) request.headers.addAll(headers);
      if (fields != null) request.fields.addAll(fields);
      if (files != null) request.files.addAll(files);

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      final data = _handleResponse(response, showSnackbarOnSuccess);
      return data;
    } catch (e) {

      _handleError(e, showSnackbarOnError);
      rethrow;
    } finally {
      if (showLoader) LoaderUtil.hide();
    }
  }

  dynamic _handleResponse(http.Response response, bool showSnackbarOnSuccess) {
    final res = NetworkExceptionV2.handleResponse(response); // status check
    final decoded = jsonDecode(res.body);

    if (showSnackbarOnSuccess) {
      final msg = decoded['message'] ?? 'Success';
      _showSnackbar(title: 'Success', message: msg, isError: false);
    }

    return decoded;
  }

  Map<String, String> _buildHeaders(Map<String, String>? headers) {
    return {
      'Content-Type': 'application/json',
      if (headers != null) ...headers,
    };
  }

  void _handleError(Object error, bool showSnackbar) {
    if (showSnackbar) {
      _showSnackbar(title: 'Error', message: error.toString(), isError: true);
    }
  }

  void _showSnackbar({required String title, required String message, required bool isError}) {
    Get.snackbar(

      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: isError ? Colors.red.shade300 : Colors.green.shade400,
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(10),
    );
  }


}
