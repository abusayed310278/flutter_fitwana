import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/exercise_plan/model/coach_exercise_list_model.dart';
import 'package:fitwnata_app/network/data_handling.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class ExerciseListController extends GetxController {
  Rx<CoachExerciseListModel> coachExerciseListModel = CoachExerciseListModel().obs;
  HttpNetworkService httpNetworkService = HttpNetworkService();
  StorageService storageService = StorageService.instance;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    fetchCoachExerciseListAPI();
    super.onInit();
  }
  Future<bool> fetchCoachExerciseListAPI() async {
    final token = storageService.getAuthToken();

    try {
      isLoading.value =true;

      final response = await httpNetworkService.get(
        ApiConstants.baseUrl + ApiConstants.showCoachExercise,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        showLoader: false,
        showSnackbarOnError: true,
        showSnackbarOnSuccess: false,
      );

      coachExerciseListModel.value = CoachExerciseListModel.fromJson(response);
 if(coachExerciseListModel.value.status ==true){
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