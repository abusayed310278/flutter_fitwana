import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/workout_plan/model/coach_workout_list_model.dart';
import 'package:fitwnata_app/network/data_handling.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class WorkoutListController extends GetxController {
  Rx<CoachWorkoutListModel> coachWorkoutListModel = CoachWorkoutListModel().obs;
  HttpNetworkService httpNetworkService = HttpNetworkService();
  StorageService storageService = StorageService.instance;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    fetchCoachWorkoutListAPI();
    super.onInit();
  }
  Future<bool> fetchCoachWorkoutListAPI() async {
    final token = storageService.getAuthToken();

    try {
      isLoading.value =true;

      final response = await httpNetworkService.get(
        ApiConstants.baseUrl + ApiConstants.showCoachWorkout,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        showLoader: false,
        showSnackbarOnError: true,
        showSnackbarOnSuccess: false,
      );

      coachWorkoutListModel.value = CoachWorkoutListModel.fromJson(response);
 if(coachWorkoutListModel.value.status ==true){
   return true;
 }else{
  return false;
 }
    } catch (e, s) {
      debugPrint('Login error: $e');
      debugPrint('Stack trace: $s');
      return false;
    } finally{
      isLoading.value =false;
    }
  }

}