import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/features/trainer/trainer_dashboard/model/coach_information_model.dart';
import 'package:fitwnata_app/features/trainer/trainer_dashboard/model/trainer_dashboard_model.dart';
import 'package:fitwnata_app/network/data_handling.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class TrainerDashboardController extends GetxController {
HttpNetworkService httpNetworkService  = HttpNetworkService();
Rx<TrainerDashboardModel> trainerDashboardModel = TrainerDashboardModel().obs;
Rx<CoachInformationModel> coachInformationModel = CoachInformationModel().obs;
final StorageService storageService = StorageService.instance;
 RxBool isLoading = false.obs;
@override
  void onInit() {
  fetchTrainerDataAPI();
  fetchTrainerInformation();
    super.onInit();
  }

Future<bool> fetchTrainerDataAPI() async {
  final token = storageService.getAuthToken();

  try {
    isLoading.value = true;

    final response = await httpNetworkService.get(
      ApiConstants.baseUrl + ApiConstants.trainerDashboard,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      showLoader: false,
      showSnackbarOnError: true,
      showSnackbarOnSuccess: false,
    );

    trainerDashboardModel.value = TrainerDashboardModel.fromJson(response);
    isLoading.value = false;

    return true;
  } catch (e, s) {
    debugPrint('Login error: $e');
    debugPrint('Stack trace: $s');
    isLoading.value = false;

    return false;
  }
}
Future<bool> fetchTrainerInformation() async {
  final token = storageService.getAuthToken();

  try {
    isLoading.value = true;

    final response = await httpNetworkService.get(
      ApiConstants.baseUrl + ApiConstants.coachInformation,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      showLoader: false,
      showSnackbarOnError: true,
      showSnackbarOnSuccess: false,
    );

    coachInformationModel.value = CoachInformationModel.fromJson(response);
    isLoading.value = false;

    return true;
  } catch (e, s) {
    debugPrint('Login error: $e');
    debugPrint('Stack trace: $s');
    isLoading.value = false;

    return false;
  }
}

}