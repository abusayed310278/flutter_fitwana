import 'dart:io';
import 'package:fitwnata_app/core/components/custom_snackbar_widget.dart';
import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/features/nutrition/models/meal_plan_model.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/meal_plan/create_edit_meal_plan_screen.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/meal_plan/model/meal_plan_list_model.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/recipe_plan/controller/recipe_list_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/recipe_plan/model/recipe_list_model.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:fitwnata_app/network/data_handling.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

enum MealPlanGoal {
  generalHealth,
  weightLoss,
  muscleGain,
}

enum MealPlanDifficulty {
  easy,
  medium,
  hard,
}
enum MealType {
  breakfast,
  lunch,
  dinner,
  snack
}
class CreateEditMealPlanController extends GetxController {
  HttpNetworkService httpNetworkService = HttpNetworkService();
  Rx<MealPlanListData> mealPlanData= MealPlanListData().obs;
  StorageService storageService = StorageService.instance;
  RxBool isLoading = false.obs;
  RxBool isEditMode = false.obs;
  // Text controllers
  Rx<TextEditingController> titleTextController = TextEditingController().obs;
  Rx<TextEditingController> descriptionTextController = TextEditingController().obs;
  Rx<TextEditingController> durationTextController = TextEditingController().obs;
  Rx<TextEditingController> totalCaloriesTextController = TextEditingController().obs;

  // Image
  Rx<File?> mealPlanImage = File("").obs;
  final networkMealPlanImage = Rx<String?>(null);

  RxList<MealAssignmentModel> mealAssignments = <MealAssignmentModel>[].obs;

  // Dropdown selections
  Rx<MealPlanGoal?> selectedGoal = Rx<MealPlanGoal?>(null);
  Rx<MealPlanDifficulty?> selectedDifficulty = Rx<MealPlanDifficulty?>(null);

  // Switch (mark as premium)
  RxBool isPremium = false.obs;

  // Lifecycle
  @override
  void onInit() {
    if(Get.arguments !=null){
      MealPlanListData fetchingSingleRecipeData = Get.arguments as MealPlanListData;
      mealPlanData.value = fetchingSingleRecipeData;
      isEditMode.value=true;
      _loadMealPlanData(mealPlanData.value);
    }
    super.onInit();


  }

  /// Loads meal plan data into fields if editing
  void _loadMealPlanData(MealPlanListData data) {
    // --- Text Fields ---
    titleTextController.value.text = data.title ?? '';
    descriptionTextController.value.text = data.description ?? '';
    durationTextController.value.text = data.durationDays?.toString() ?? '';
    totalCaloriesTextController.value.text = data.totalCalories?.toString() ?? '';

    // --- Dropdowns ---
    print(data.goal.toString());
    print(data.id.toString());

    if (data.goal != null) {
      print(data.goal.toString());

      selectedGoal.value = _getGoalFromString(data.goal.toString());
      print(selectedGoal.value);
    }
    print("what is selected goal${selectedGoal.value}");

    if (data.difficulty != null) {
      selectedDifficulty.value = _getDifficultyFromString(data.difficulty.toString());
    }

    // --- Switch ---
    isPremium.value = data.isPremium=="0"?false:true;

    // --- Image ---
    if (data.imageUrl != null) {
      networkMealPlanImage.value = data.imageUrl.toString();
    }
    if (isEditMode.value && mealPlanData.value.mealRecipes != null) {
      for (final a in mealPlanData.value.mealRecipes!) {
        final assignment = MealAssignmentModel();
        assignment.dayOfWeekController.text = a.dayOfWeek.toString();
        assignment.selectedMealType.value = MealType.values.firstWhereOrNull(
              (e) => e.name.toLowerCase() == a.mealType!.toLowerCase(),
        );        assignment.selectedRecipe.value = Get.find<RecipeListController>()
            .recipeListModel.value.data
            ?.firstWhereOrNull((r) => r.id.toString() == a.recipeId.toString());
        mealAssignments.add(assignment);
      }
    }

  }

  Future<http.MultipartRequest?> createEditMealPlanFormData(String url) async {
    final request = http.MultipartRequest('POST', Uri.parse(url));

    // 🧩 Basic sanity check
    if (url.trim().isEmpty) {
      MySnackBar(
        title: LangKeys.error.tr.capitalize.toString(),
        message: "Invalid request URL.",
        isError: true,
      );
      return null;
    }

    // 📝 Validate main fields
    final title = titleTextController.value.text.trim();
    final description = descriptionTextController.value.text.trim();
    final duration = durationTextController.value.text.trim();
    final totalCalories = totalCaloriesTextController.value.text.trim();

    if (title.isEmpty || description.isEmpty) {
      MySnackBar(
        title: LangKeys.error.tr.capitalize.toString(),
        message: "Please fill in both Title and Description.",
        isError: true,
      );
      return null;
    }

    // 🧮 Validate numeric fields
    if (duration.isNotEmpty && int.tryParse(duration) == null) {
      MySnackBar(
        title: LangKeys.error.tr.capitalize.toString(),
        message: "Duration must be a valid number of days.",
        isError: true,
      );
      return null;
    }

    if (totalCalories.isNotEmpty && int.tryParse(totalCalories) == null) {
      MySnackBar(
        title: LangKeys.error.tr.capitalize.toString(),
        message: "Total calories must be a valid number.",
        isError: true,
      );
      return null;
    }

    // ✅ Add ID if editing
    if (isEditMode.value && mealPlanData.value.id != null) {
      request.fields['id'] = mealPlanData.value.id.toString();
    }

    // 🧾 Add main fields
    request.fields['title'] = title;
    request.fields['description'] = description;
    if (duration.isNotEmpty) request.fields['duration_days'] = duration;
    if (totalCalories.isNotEmpty) request.fields['total_calories'] = totalCalories;

    request.fields['difficulty'] = selectedDifficulty.value?.name ?? 'easy';
    request.fields['goal'] = selectedGoal.value?.name != null
        ? toSnakeCase(selectedGoal.value!.name)
        : 'general_health';
    request.fields['is_premium'] = isPremium.value ? '1' : '0';

    // 🍽 Validate and add meal assignments
    if (mealAssignments.isEmpty) {
      MySnackBar(
        title: LangKeys.error.tr.capitalize.toString(),
        message: "Please assign at least one meal.",
        isError: true,
      );
      return null;
    }

    for (int i = 0; i < mealAssignments.length; i++) {
      final assignment = mealAssignments[i];

      final day = assignment.dayOfWeekController.text.trim();
      final mealType = assignment.selectedMealType.value?.name ?? '';
      final recipeId = assignment.selectedRecipe.value?.id;

      if (day.isEmpty || mealType.isEmpty || recipeId == null) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please complete all fields for meal assignment ${i + 1}.",
          isError: true,
        );
        return null;
      }

      request.fields['assignments[$i][day_of_week]'] = day;
      request.fields['assignments[$i][meal_type]'] = mealType;
      request.fields['assignments[$i][recipe_id]'] = recipeId.toString();
    }

    // 🖼️ Add image (only if new image selected and valid)
// 🖼️ Handle meal plan image
    final imageFile = mealPlanImage.value;

    if (imageFile != null && imageFile.path.trim().isNotEmpty) {
      final file = File(imageFile.path);
      if (await file.exists()) {
        // ✅ Valid image file — upload it
        request.files.add(await http.MultipartFile.fromPath('image', file.path));
      } else {
        // ❌ File path provided but file doesn't actually exist
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Selected image file does not exist.",
          isError: true,
        );
        return null;
      }
    } else {
      if (isEditMode.value) {
        // 🧩 Edit mode — no new image, send empty param
        request.fields['image'] = '';
      } else {
        // 🧩 Create mode — image required
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please select a meal plan image.",
          isError: true,
        );
        return null;
      }
    }
    print(request.files.length);
    return request;
  }


  Future<bool> createEditMealPlanAPI(http.MultipartRequest data) async {
    final token = storageService.getAuthToken();
    print(data);
    try {
      isLoading.value = true;
      final response = await httpNetworkService. multiPartRequest(
        isEditMode.value ==true? ApiConstants. baseUrl+ApiConstants. updateCoachMealPlans: ApiConstants. baseUrl+ApiConstants.createCoachMealPlans,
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

  /// --- Helper functions ---
  MealPlanGoal _getGoalFromString(String goal) {
    // Normalize the goal string (remove underscores and make lowercase)
    final normalizedGoal = goal.replaceAll('_', '').toLowerCase();

    return MealPlanGoal.values.firstWhere(
          (e) => e.name.replaceAll('_', '').toLowerCase() == normalizedGoal,
      orElse: () => MealPlanGoal.generalHealth,
    );
  }


  MealPlanDifficulty _getDifficultyFromString(String diff) {
    return MealPlanDifficulty.values.firstWhere(
          (e) => e.name.toLowerCase() == diff.toLowerCase(),
      orElse: () => MealPlanDifficulty.easy,
    );
  }

  // --- UI interaction methods ---
  void setGoal(MealPlanGoal? goal) => selectedGoal.value = goal;
  void setDifficulty(MealPlanDifficulty? difficulty) => selectedDifficulty.value = difficulty;
  void togglePremium(bool value) => isPremium.value = value;

  void addMealAssignment() {
    mealAssignments.add(MealAssignmentModel());
  }

  void removeMealAssignment(int index) {
    mealAssignments.removeAt(index);
  }
  String toSnakeCase(String input) {
    return input.replaceAllMapped(
      RegExp(r'([a-z0-9])([A-Z])'),
          (match) => '${match.group(1)}_${match.group(2)}',
    ).toLowerCase();
  }

}
class MealAssignmentModel {
  Rx<RecipeListData?> selectedRecipe = Rx<RecipeListData?>(null);
  TextEditingController dayOfWeekController = TextEditingController();
  Rx<MealType?> selectedMealType = Rx<MealType?>(null); // ✅ replaced controller
  MealAssignmentModel();
}

