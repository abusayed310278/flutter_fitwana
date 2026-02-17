import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/meal_plan/model/meal_plan_list_model.dart';
import 'package:fitwnata_app/network/data_handling.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class MealPlanListController extends GetxController{
  HttpNetworkService httpNetworkService = HttpNetworkService();
  Rx<MealPlanListModel> mealPlanListModel = MealPlanListModel().obs;
  final StorageService storageService = StorageService.instance;
  RxBool isLoading =false.obs;
  @override
  void onInit() {
    mealPlanListAPI({});
    super.onInit();
  }
  Future<bool> mealPlanListAPI(Map<String, dynamic> data) async {

    final token = storageService.getAuthToken();
    try {
      isLoading.value =true;
      final response = await httpNetworkService. post(
        ApiConstants. baseUrl + ApiConstants.showCoachMealPlans,
        body: data,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        showLoader: false,
        showSnackbarOnError: true,
        showSnackbarOnSuccess: false,
      );

      mealPlanListModel. value = MealPlanListModel.fromJson(response);

      return true;
    } catch (e, s) {
      debugPrint('Login error: $e');
      debugPrint('Stack trace: $s');
      return false;
    } finally{
      isLoading.value =false;
    }
  }
}