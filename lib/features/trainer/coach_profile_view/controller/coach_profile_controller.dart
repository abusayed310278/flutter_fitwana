import 'package:fitwnata_app/features/trainer/trainer_dashboard/model/coach_information_model.dart';
import 'package:fitwnata_app/network/data_handling.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:get/get.dart';

class CoachProfileController extends GetxController {
  final HttpNetworkService httpNetworkService = HttpNetworkService();
  final StorageService storageService = StorageService.instance;

  // Reactive variable to hold coach information
  final Rx<CoachInformationModel?> coachInformationModel = Rx<CoachInformationModel?>(null);

  @override
  void onInit() {
    if (Get.arguments != null ) {
      coachInformationModel.value = Get.arguments as CoachInformationModel;
    }
    super.onInit();
  }
}
