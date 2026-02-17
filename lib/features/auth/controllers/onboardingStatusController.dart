import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/features/auth/models/onboarding_status_model.dart';
import 'package:fitwnata_app/network/data_handling.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class OnboardingStatusController extends GetxController {

  HttpNetworkService _httpNetworkService = HttpNetworkService();
  Rx<OnboardingStatusModel> onboardingStatusModel = OnboardingStatusModel().obs;
  final StorageService _storageService = StorageService.instance;
  @override
  void onInit() {

    super.onInit();
  }
  Future<bool> onboardingStatusAPI() async {
 String? token  = _storageService.getAuthToken();

    try {
      final response = await _httpNetworkService.get(
        ApiConstants.baseUrl + ApiConstants.onboardingStatus,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        showLoader: false,
        showSnackbarOnError: true,
        showSnackbarOnSuccess: false,
      );

      onboardingStatusModel.value = OnboardingStatusModel.fromJson(response);

      return true;
    } catch (e, s) {
      debugPrint('Login error: $e');
      debugPrint('Stack trace: $s');
      return false;
    }
  }
}