import 'dart:io';

import 'package:fitwnata_app/core/components/custom_snackbar_widget.dart';
import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/exercise_plan/controller/exercise_list_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/exercise_plan/model/coach_exercise_list_model.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/workout_plan/controller/workout_list_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/workout_plan/model/coach_workout_list_model.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:fitwnata_app/network/data_handling.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

// ---------------- Enums ----------------
enum PreferencePlanType {
  selectPlanType,
  free,
  premium
}

enum FitnessGoals {
  selectFitnessGoal,
  weightLoss,
  muscleGain,
  endurance,
  flexibility,
  generalFitness,
}
enum DifficultyLevel {
  selectDifficulty,
  beginner,
  intermediate,
  advanced,
}

enum TrainingLocation {
  selectTrainingLocation,
  home,
  gym,
  outdoors,
  noPreference
}

enum HealthConditions {
  selectHealthCondition,
  diabetes,
  hyperTension,
  heartDisease,
  arthritis,
  none,
}

enum GenderPreference {
  selectGenderPreference,
  male,
  female,
}

enum EquipmentAvailability {
  selectEquipment,
  dumbbells,
  barbell,
  yogaMat,
  resistanceBands,
  none
}

enum PreferredWorkoutTypes {
  selectWorkoutType,
  abs,
  cardio,
  toning,
  strength,
  yoga,
  pilates
}

// ---------------- Controller ----------------
class CreateEditWorkoutPlanController extends GetxController {
  // ---- Text Controllers ----
  HttpNetworkService httpNetworkService = HttpNetworkService();
  Rx<CoachWorkoutListData> coachWorkoutListData= CoachWorkoutListData().obs;

  Rx<TextEditingController> workoutTitleTextController = TextEditingController().obs;
  Rx<TextEditingController> durationMinutesTextController = TextEditingController().obs;
  Rx<TextEditingController> descriptionTextController = TextEditingController().obs;
  Rx<TextEditingController> caloriesBurnedTextController = TextEditingController().obs;

  // Image
  Rx<File?> workoutImage = File("").obs;
  final networkWorkoutImage = Rx<String?>(null);
  // Rx<TextEditingController> thumbnailURLTextController = TextEditingController().obs;
  Rx<TextEditingController> tagsTextController = TextEditingController().obs;
  Rx<DateTime?> selectedPublishDate = Rx<DateTime?>(null);
  // ---- Dropdown Reactive Values ----
  Rx<PreferencePlanType> selectedPlanType = PreferencePlanType.selectPlanType.obs;
  Rx<DifficultyLevel> selectedDifficulty = DifficultyLevel.selectDifficulty.obs;
  Rx<FitnessGoals> selectedFitnessGoal = FitnessGoals.selectFitnessGoal.obs;
  Rx<TrainingLocation> selectedTrainingLocation = TrainingLocation.selectTrainingLocation.obs;
  Rx<HealthConditions> selectedHealthCondition = HealthConditions.selectHealthCondition.obs;
  Rx<GenderPreference> selectedGenderPreference = GenderPreference.selectGenderPreference.obs;
  Rx<EquipmentAvailability> selectedEquipment = EquipmentAvailability.selectEquipment.obs;
  Rx<PreferredWorkoutTypes> selectedWorkoutType = PreferredWorkoutTypes.selectWorkoutType.obs;

  StorageService storageService = StorageService.instance;
  RxBool isLoading = false.obs;
  RxBool isEditMode = false.obs;
  // --------- ExcerciseItem -------------

  var exercises = <ExerciseItem>[].obs;

@override
  void onInit() {
  if(Get.arguments !=null){
    CoachWorkoutListData fetchingSingleWorkoutData = Get.arguments as CoachWorkoutListData;
    coachWorkoutListData.value = fetchingSingleWorkoutData;
    isEditMode.value=true;
    loadWorkoutData(coachWorkoutListData.value);
  }
    super.onInit();
  }
  // Dummy data for now (will come from backend in future)

  // ---- Utility to load data from backend (Edit mode) ----
  void loadWorkoutData(CoachWorkoutListData data) {
    // Text fields
    workoutTitleTextController.value.text = data.title ?? '';
    durationMinutesTextController.value.text = data.durationMinutes ?? '';
    descriptionTextController.value.text = data.description ?? '';
    caloriesBurnedTextController.value.text = data.caloriesBurned ?? '';
    networkWorkoutImage.value= data.imageUrl;
    if (data.publishedAt != null && data.publishedAt.toString().isNotEmpty) {
      selectedPublishDate.value = DateTime.tryParse(data.publishedAt!);
    }
    // Dropdowns (convert string from backend → enum)
    selectedPlanType.value = _getEnumValue(PreferencePlanType.values, data.isPremium=="0"?"free":"premium");
    selectedFitnessGoal.value = _getEnumValue(FitnessGoals.values, data.fitnessGoals);
    selectedDifficulty.value = _getEnumValue(DifficultyLevel.values, data.level);
    selectedTrainingLocation.value = _getEnumValue(TrainingLocation.values, data.trainingLocation);
    selectedHealthCondition.value = _getEnumValue(HealthConditions.values, data.healthConditions);
    selectedGenderPreference.value = _getEnumValue(GenderPreference.values, data.genderPreference);
    selectedEquipment.value = _getEnumValue(EquipmentAvailability.values, data.equipment);
    selectedWorkoutType.value = _getEnumValue(PreferredWorkoutTypes.values, data.type);
    // --- Exercises (new addition) ---
    exercises.clear();
    if (data.exercises != null && data.exercises!.isNotEmpty) {
      final exerciseController = Get.find<ExerciseListController>();

      for (var ex in data.exercises!) {
        final matchingExercise = exerciseController.coachExerciseListModel.value.data!
            .firstWhereOrNull((e) => e.id == ex.id);

        final item = ExerciseItem();
        item.selectedExercise.value = matchingExercise;
        item.orderController.value.text = ex.pivot!.order?.toString() ?? '';
        item.setsController.value.text = ex.pivot!.sets?.toString() ?? '';
        item.repsController.value.text = ex.pivot!.reps?.toString() ?? '';
        item.durationController.value.text = ex.pivot!.durationSeconds ?? '';

        exercises.add(item);
      }
    }
  }
  Future<http.MultipartRequest?> createEditExerciseFormData(String url) async {
    final request = http.MultipartRequest('POST', Uri.parse(url));

      // 🔹 Required fields
      if (workoutTitleTextController.value.text.trim().isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please enter a workout title",
          isError: true,
        );
        return null;
      }
      if (durationMinutesTextController.value.text.trim().isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please enter workout duration",
          isError: true,
        );
        return null;
      }
      if (descriptionTextController.value.text.trim().isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please enter workout description",
          isError: true,
        );
        return null;
      }
      if (caloriesBurnedTextController.value.text.trim().isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please enter calories burned",
          isError: true,
        );
        return null;
      }
      if (selectedPublishDate.value == null) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please select a publish date",
          isError: true,
        );
        return null;
      }
      if (selectedPlanType.value.name.isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please select a plan type",
          isError: true,
        );
        return null;
      }
      if (selectedDifficulty.value.name.isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please select difficulty level",
          isError: true,
        );
        return null;
      }
      if (selectedFitnessGoal.value.name.isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please select a fitness goal",
          isError: true,
        );
        return null;
      }
      if (selectedTrainingLocation.value.name.isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please select a training location",
          isError: true,
        );
        return null;
      }
      if (selectedHealthCondition.value.name.isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please select a health condition",
          isError: true,
        );
        return null;
      }
      if (selectedGenderPreference.value.name.isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please select gender preference",
          isError: true,
        );
        return null;
      }
      if (selectedEquipment.value.name.isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please select equipment type",
          isError: true,
        );
        return null;
      }
      if (selectedWorkoutType.value.name.isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please select workout type",
          isError: true,
        );
        return null;
      }
      if(isEditMode.value == false){


      if (workoutImage.value == null || workoutImage.value!.path.isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please upload a workout image",
          isError: true,
        );
        return null;
      }
      }
      // 🔹 Exercise list validation
      if (exercises.isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please add at least one exercise",
          isError: true,
        );
        return null;
      }

      for (int i = 0; i < exercises.length; i++) {
        final exercise = exercises[i];
        final selected = exercise.selectedExercise.value;

        if (selected == null) {
          MySnackBar(
            title: LangKeys.error.tr.capitalize.toString(),
            message: "Please select an exercise for item ${i + 1}",
            isError: true,
          );
          return null;
        }

        if (exercise.setsController.value.text.trim().isEmpty ||
            exercise.repsController.value.text.trim().isEmpty) {
          MySnackBar(
            title: LangKeys.error.tr.capitalize.toString(),
            message: "Please fill sets and reps for exercise ${i + 1}",
            isError: true,
          );
          return null;
        }
      }

    // 🔹 Add main fields
    if (isEditMode.value == true) {
      request.fields['id'] = coachWorkoutListData.value.id.toString();
    }

    request.fields['title'] = workoutTitleTextController.value.text.trim();
    request.fields['duration_minutes'] = durationMinutesTextController.value.text.trim();
    request.fields['description'] = descriptionTextController.value.text.trim();
    request.fields['calories_burned'] = caloriesBurnedTextController.value.text.trim();
    request.fields['tags[]'] = '1';
    request.fields['published_at'] = DateFormat("yyyy-MM-dd").format(selectedPublishDate.value!);
    request.fields['plan_type'] = selectedPlanType.value.name.trim();
    request.fields['level'] = selectedDifficulty.value.name.trim();
    request.fields['fitness_goals'] = selectedFitnessGoal.value.name.trim();
    request.fields['training_location'] = selectedTrainingLocation.value.name.trim();
    request.fields['health_conditions'] = selectedHealthCondition.value.name.trim();
    request.fields['gender_preference'] = selectedGenderPreference.value.name.trim();
    request.fields['equipment'] = selectedEquipment.value.name.trim();
    request.fields['type'] = selectedWorkoutType.value.name.trim();

    // 🔹 Upload image file (replaces thumbnail_url)
    if (workoutImage.value != null && workoutImage.value!.path.isNotEmpty) {
      final file = await http.MultipartFile.fromPath(
        'image', // <-- use the field name "image"
        workoutImage.value!.path,
      );
      request.files.add(file);
    }

    // ---- 🔹 Add exercises list ----
    for (int i = 0; i < exercises.length; i++) {
      final exercise = exercises[i];
      final selected = exercise.selectedExercise.value;

      if (selected != null) {
        request.fields['exercises[$i][exercise_id]'] = selected.id.toString();
        request.fields['exercises[$i][sets]'] = exercise.setsController.value.text.trim();
        request.fields['exercises[$i][reps]'] = exercise.repsController.value.text.trim();
        request.fields['exercises[$i][duration_seconds]'] =
            exercise.durationController.value.text.trim();
        request.fields['exercises[$i][order]'] = exercise.orderController.value.text.trim();
      }
    }

    return request;
  }
  Future<bool> createEditWorkoutAPI(http.MultipartRequest data) async {
    print(data);

    final token = storageService.getAuthToken();
    try {
      isLoading.value = true;
      final response = await httpNetworkService. multiPartRequest(
        isEditMode.value ==true? ApiConstants. baseUrl+ApiConstants. updateCoachWorkout: ApiConstants. baseUrl+ApiConstants. createCoachWorkout,
        requestBody: data,
        headers: {
          'Accept': 'application/json',
          'content-type': 'multipart/form-data',
          'Authorization': 'Bearer $token',
        },
        showLoader: false,
        showSnackbarOnError: true,
        showSnackbarOnSuccess: true,
      );
      if(response["status"] ==true){
        return true;
      }else{
        return false;
      }

    } catch (e, s) {
      debugPrint('Login error: $e');
      debugPrint('Stack trace: $s');
      return false;
    } finally{
      isLoading.value = false;

    }
  }




// Add new empty exercise card
  void addExercise() {
    exercises.add(ExerciseItem());
  }
  // Remove exercise card
  void removeExercise(int index) {
    if (index >= 0 && index < exercises.length) {
      exercises.removeAt(index);
    }
  }
  // ---- Helper: Safe enum conversion from backend ----
  T _getEnumValue<T>(List<T> values, dynamic backendValue) {
    try {
      return values.firstWhere(
            (e) => e.toString().split('.').last.toLowerCase() == backendValue.toString().toLowerCase(),
        orElse: () => values.first,
      );
    } catch (e) {
      return values.first;
    }
  }

  // ---- Helper: Convert enums to user-friendly string ----
  String enumToLabel(dynamic value) {
    final str = value.toString().split('.').last;
    final formatted = str.replaceAllMapped(
      RegExp(r'([A-Z])'),
          (match) => ' ${match.group(0)}',
    );
    return formatted[0].toUpperCase() + formatted.substring(1);
  }

  void setPublishDate(DateTime date) {
    selectedPublishDate.value = date;
  }

}
// ---------------- Exercise Model ----------------
class ExerciseItem {
  Rx<CoachExerciseListData?> selectedExercise = Rx<CoachExerciseListData?>(null);
  Rx<TextEditingController> orderController = TextEditingController().obs;
  Rx<TextEditingController> setsController = TextEditingController().obs;
  Rx<TextEditingController> repsController = TextEditingController().obs;
  Rx<TextEditingController> durationController = TextEditingController().obs;

  ExerciseItem();
}