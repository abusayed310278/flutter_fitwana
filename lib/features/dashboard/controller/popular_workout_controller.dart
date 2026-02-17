import 'package:fitwnata_app/core/components/custom_snackbar_widget.dart';
import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/network/http_network_service.dart';
import 'package:get/get.dart';
import 'package:fitwnata_app/features/dashboard/model/popular_workout_model.dart';

class PopularWorkoutController extends GetxController {
  Rx<PopularWorkoutModel> popularWorkoutModel = PopularWorkoutModel().obs;
  RxBool popularWorkoutLoader = false.obs;

  final HttpNetworkServiceOLD _httpService = HttpNetworkServiceOLD();

  @override
  void onInit() {
    fetchPopularWorkout();
    super.onInit();
  }

  Future<bool> fetchPopularWorkout() async {
    popularWorkoutLoader.value = true;
    try {
      final response = await _httpService.dio.get(ApiConstants.popularWorkout);
      print(response);
      if (response.statusCode == 200 && response.data != null) {
        popularWorkoutModel.value = PopularWorkoutModel.fromJson(response.data);
        return true;
      } else {
        MySnackBar(title: "Error", message: "Failed to fetch workouts", isError: true);
        return false;
      }
    } catch (e,s) {
      MySnackBar(title: "Error", message: e.toString(), isError: true);
      print("what i got here");
      print("${e}");
      print("${s}");
      return false;
    } finally {
      popularWorkoutLoader.value = false;
    }
  }
}
