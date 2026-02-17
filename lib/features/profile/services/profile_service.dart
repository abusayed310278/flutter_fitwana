import 'dart:convert';

import 'package:get/get.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/services/api_service.dart';
import '../../../core/models/api_response.dart';
import '../models/profile_model.dart';
import '../../auth/models/user_model.dart';

class ProfileService {
  final ApiService _apiService = ApiService.instance;

  /// Get user profile
  Future<ProfileResponse> getProfile() async {
    try {
      final response = await _apiService.get<ProfileResponse>(
        ApiConstants.profile,
        fromJson: (json) {
          print('ProfileService.getProfile: Received JSON data: $json');
          // The json here is already the 'data' field from the API response
          if (json is Map<String, dynamic>) {
            return ProfileResponse.fromJson(json);
          } else {
            throw Exception('Unexpected JSON structure in profile response data');
          }
        },
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw response.message;
      }
    } catch (e) {
      print('ProfileService.getProfile error: $e');
      rethrow;
    }
  }

  /// Update user profile
  Future<ProfileResponse> updateProfile(Map<String, dynamic> data) async {
    try {
      // Use PUT method for updates instead of POST
      final response = await _apiService.put<ProfileResponse>(
        ApiConstants.profile,
        data: data,

        fromJson: (json) {
          print('ProfileService.updateProfile: Received JSON data: $json');
          // The json here is already the 'data' field from the API response
          if (json is Map<String, dynamic>) {
            return ProfileResponse.fromJson(json);
          } else {
            throw Exception('Unexpected JSON structure in update profile response data');
          }
        },
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw response.message;
      }
    } catch (e) {
      print('ProfileService.updateProfile error: $e');
      rethrow;
    }
  }
  Future<dynamic> uploadAvatar(dynamic data) async {
    try {
      // Use PUT method for updates instead of POST
      final response = await _apiService.post(
        ApiConstants.profileAvatar,
        data: data,

        fromJson: (json) {
          print('ProfileService.updateProfile: Received JSON data: $json');
          // The json here is already the 'data' field from the API response
          if (json is Map<String, dynamic>) {
            return json;
          } else {
            throw Exception('Unexpected JSON structure in update profile response data');
          }
        },
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw response.message;
      }
    } catch (e,s) {
      print('ProfileService.updateProfile error: $e');
      print("Do i get profile usere{}");
      rethrow;
    }
  }

  /// Get user avatar
  Future<AvatarResponse> getAvatar() async {
    try {
      final response = await _apiService.get<AvatarResponse>(
        ApiConstants.profileAvatar,
        fromJson: (json) {
          print('ProfileService.getAvatar: Received JSON data: $json');
          // The json here is already the 'data' field from the API response
          if (json is Map<String, dynamic>) {
            return AvatarResponse.fromJson(json);
          } else {
            throw Exception('Unexpected JSON structure in avatar response data');
          }
        },
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw response.message;
      }
    } catch (e) {
      print('ProfileService.getAvatar error: $e');
      rethrow;
    }
  }
}