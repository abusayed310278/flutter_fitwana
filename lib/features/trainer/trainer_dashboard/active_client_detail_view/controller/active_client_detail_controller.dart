import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/features/trainer/trainer_dashboard/active_client_detail_view/model/active_client_detail_model.dart';
import 'package:fitwnata_app/features/trainer/trainer_dashboard/model/trainer_dashboard_model.dart';
import 'package:fitwnata_app/network/data_handling.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class ActiveClientDetailController extends GetxController {
  HttpNetworkService httpNetworkService = HttpNetworkService();
  StorageService storageService = StorageService.instance;
  Rx<ActiveClients> activeClients = ActiveClients().obs;
  RxBool isLoading = false.obs;
  Rx<ActiveClientDetailModel> activeClientDetailModel = ActiveClientDetailModel().obs;
@override
  void onInit() {
  if(Get.arguments !=null){
    ActiveClients fetchActiveClients = Get.arguments as ActiveClients;
    activeClients.value = fetchActiveClients;
    WidgetsFlutterBinding.ensureInitialized().addPostFrameCallback((timeStamp) {
      activeClientDetailAPI();

    },);
  }
    super.onInit();
  }


  Future<bool> activeClientDetailAPI() async {
  final token = storageService.getAuthToken();
    try {
      isLoading.value =true;
      final response = await httpNetworkService. get(
        ApiConstants. baseUrl + ApiConstants.coachClientInfo(activeClients.value.id.toString()),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        showLoader: false,
        showSnackbarOnError: true,
        showSnackbarOnSuccess: false,
      );

      activeClientDetailModel. value = ActiveClientDetailModel.fromJson(response);

      return true;
    } catch (e, s) {
      debugPrint('Login error: $e');
      debugPrint('Stack trace: $s');
      return false;
    } finally{
      isLoading.value=false;
    }
  }
}