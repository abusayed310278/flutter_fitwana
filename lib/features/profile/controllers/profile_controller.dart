import 'dart:io';

import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../services/profile_service.dart';
import '../models/profile_model.dart';
import '../../auth/models/user_model.dart' as userModel;

class ProfileController extends GetxController {
  final ProfileService _profileService = ProfileService();

  // Observable variables
  final isLoading = false.obs;
  final user = Rxn<userModel.User>();
  final profile = Rxn<Profile>();
  final avatarUrl = ''.obs;
  Rx<File> profileImage = File("").obs;


  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  /// Load user profile
  Future<void> loadProfile() async {
    try {
      isLoading.value = true;
      final profileResponse = await _profileService.getProfile();
      user.value = profileResponse.user;
      profile.value = profileResponse.profile;
      
      // Try to load avatar from profile or user (prioritizing new fields)
      // First check profile object for profile_image_url
      if (profileResponse.profile?.profileImageUrl != null && profileResponse.profile!.profileImageUrl!.isNotEmpty) {
        avatarUrl.value = profileResponse.profile!.profileImageUrl!;
      } 
      // Then check user object for profile_photo_url
      else if (profileResponse.user.profilePhotoUrl != null && profileResponse.user.profilePhotoUrl!.isNotEmpty) {
        avatarUrl.value = profileResponse.user.profilePhotoUrl!;
      }
      // Then check profile object for old avatarUrl field
      else if (profileResponse.profile?.avatarUrl != null && profileResponse.profile!.avatarUrl!.isNotEmpty) {
        avatarUrl.value = profileResponse.profile!.avatarUrl!;
      }
      // Finally check user object for old avatar field
      else if (profileResponse.user.profilePhotoUrl != null && profileResponse.user.profilePhotoUrl!.isNotEmpty) {
        avatarUrl.value = profileResponse.user.profilePhotoUrl!;
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load profile: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Update user profile
  Future<bool> updateProfile(Map<String, dynamic> data) async {
    try {
      isLoading.value = true;
      final profileResponse = await _profileService.updateProfile(data);
      user.value = profileResponse.user;
      profile.value = profileResponse.profile;
      
      // Update avatar URL from user or profile (prioritizing new fields)
      // First check profile object for profile_image_url
      if (profileResponse.profile?.profileImageUrl != null && profileResponse.profile!.profileImageUrl!.isNotEmpty) {
        avatarUrl.value = profileResponse.profile!.profileImageUrl!;
      } 
      // Then check user object for profile_photo_url
      else if (profileResponse.user.profilePhotoUrl != null && profileResponse.user.profilePhotoUrl!.isNotEmpty) {
        avatarUrl.value = profileResponse.user.profilePhotoUrl!;
      }
      // Then check profile object for old avatarUrl field
      else if (profileResponse.profile?.avatarUrl != null && profileResponse.profile!.avatarUrl!.isNotEmpty) {
        avatarUrl.value = profileResponse.profile!.avatarUrl!;
      }
      // Finally check user object for old avatar field
      else if (profileResponse.user.profilePhotoUrl != null && profileResponse.user.profilePhotoUrl!.isNotEmpty) {
        avatarUrl.value = profileResponse.user.profilePhotoUrl!;
      }
      
      Get.snackbar(
        'Success',
        'Profile updated successfully',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      
      return true;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to update profile: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }
  Future<bool> uploadAvatar(dynamic data) async {
    try {
      isLoading.value = true;
      final profileResponse = await _profileService.uploadAvatar(data);
      user.value = userModel.User.fromJson(profileResponse["user"]);
      profile.value = Profile.fromJson(profileResponse["profile"]);

      // Update avatar URL from user or profile (prioritizing new fields)
      // First check profile object for profile_image_url
      if ( profile.value?.profileImageUrl != null &&  profile.value!.profileImageUrl!.isNotEmpty) {
        avatarUrl.value =  profile.value!.profileImageUrl!;
      }
      // Then check user object for profile_photo_url
      else if (user.value!.profilePhotoUrl != null && user.value!.profilePhotoUrl!.isNotEmpty) {
        avatarUrl.value = profileResponse.user.profilePhotoUrl!;
      }
      // Then check profile object for old avatarUrl field
      else if ( profile.value?.avatarUrl != null &&  profile.value!.avatarUrl!.isNotEmpty) {
        avatarUrl.value =  profile.value!.avatarUrl!;
      }
      // Finally check user object for old avatar field
      else if (user.value!.profilePhotoUrl != null && user.value!.profilePhotoUrl!.isNotEmpty) {
        avatarUrl.value = user.value!.profilePhotoUrl!;
      }

      Get.snackbar(
        'Success',
        'Profile updated successfully',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      return true;
    } catch (e,s) {
      Get.snackbar(
        'Error',
        'Failed to11122222 update profile: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      print("error${e.toString()}");
      print("stackTraceError${s.toString()}");
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Load user avatar
  Future<void> loadAvatar() async {
    try {
      final avatarResponse = await _profileService.getAvatar();
      avatarUrl.value = avatarResponse.avatarUrl;
    } catch (e) {
      print('Failed to load avatar: $e');
      // Keep existing avatar or empty string
    }
  }
}