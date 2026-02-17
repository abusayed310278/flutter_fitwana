import 'dart:io';
import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/recipe_plan/model/recipe_list_model.dart';
import 'package:fitwnata_app/network/data_handling.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

enum MealPlanDifficulty {
  easy,
  medium,
  hard,
}

class CreateEditRecipePlanController extends GetxController {
  HttpNetworkService httpNetworkService = HttpNetworkService();
  Rx<RecipeListData> recipeListData= RecipeListData().obs;
  StorageService storageService = StorageService.instance;
  RxBool isLoading = false.obs;
  RxBool isEditMode = false.obs;
  // --------------------- Text Controllers ---------------------
  final titleTextController = TextEditingController().obs;
  final descriptionTextController = TextEditingController().obs;
  final caloriesTextController = TextEditingController().obs;
  final proteinTextController = TextEditingController().obs;
  final carbsTextController = TextEditingController().obs;
  final fatTextController = TextEditingController().obs;
  final prepTimeTextController = TextEditingController().obs;
  final cookTimeTextController = TextEditingController().obs;
  final servingsTextController = TextEditingController().obs;
  final tagsTextController = TextEditingController().obs;

  // --------------------- Other Fields ---------------------
  final recipePlanImage = Rx<File?>(null);
  final networkRecipePlanImage = Rx<String?>(null);
  final isPremium = false.obs;
  final difficulty = Rx<MealPlanDifficulty?>(null);

  // --------------------- Dynamic Lists ---------------------
  final ingredients = <IngredientsItem>[].obs;
  final instructions = <InstructionsItem>[].obs;

  // --------------------- Init (Load Edit Data) ---------------------
  @override
  void onInit() {
    if(Get.arguments !=null){
      RecipeListData fetchingSingleRecipeData = Get.arguments as RecipeListData;
      recipeListData.value = fetchingSingleRecipeData;
      isEditMode.value=true;
      _loadDataFromArguments(recipeListData.value);
    }
    super.onInit();
  }

  // --------------------- Load Data from Other Screen ---------------------
  void _loadDataFromArguments(RecipeListData data) {


    titleTextController.value.text = data.title ?? '';
    descriptionTextController.value.text = data.description ?? '';
    caloriesTextController.value.text = data.calories ?? '';
    proteinTextController.value.text = data.protein ?? '';
    carbsTextController.value.text = data.carbs ?? '';
    fatTextController.value.text = data.fat ?? '';
    prepTimeTextController.value.text = data.prepTime ?? '';
    cookTimeTextController.value.text = data.cookTime ?? '';
    servingsTextController.value.text = data.servings ?? '';
    tagsTextController.value.text = data.tags ?? '';

    isPremium.value = data.isPremium ?? false;

    // Load difficulty safely
    final diff = data.difficulty;
    if (diff != null && diff is String) {
      difficulty.value = MealPlanDifficulty.values.firstWhereOrNull(
            (e) => e.name == diff,
      );
    }

    // Load image if available
    final imagePath = data.imageUrl;
    if (imagePath != null && imagePath is String && imagePath.isNotEmpty) {
      networkRecipePlanImage.value = imagePath;
    }

    // Load ingredients
    final ingList = data.ingredients;
    if (ingList is List) {
      ingredients.assignAll(
        ingList!.map((e) => IngredientsItem(initialValue: e.toString())).toList(),
      );
    }

    // Load instructions
    final insList = data.instructions;
    if (insList is List) {
      instructions.assignAll(
        insList!.map((e) => InstructionsItem(initialValue: e.toString())).toList(),
      );
    }
  }

  Future<http.MultipartRequest> createEditRecipeFormData(String url) async {
    // Build a POST request
    final request = http.MultipartRequest('POST', Uri.parse(url));

    // Add ID if editing
    if (isEditMode.value == true && recipeListData.value.id != null) {
      request.fields['id'] = recipeListData.value.id.toString();
    }

    // Add main fields
    request.fields['title'] = titleTextController.value.text.trim();
    request.fields['description'] = descriptionTextController.value.text.trim();
    request.fields['calories'] = caloriesTextController.value.text.trim();
    request.fields['protein'] = proteinTextController.value.text.trim();
    request.fields['carbs'] = carbsTextController.value.text.trim();
    request.fields['fat'] = fatTextController.value.text.trim();
    request.fields['prep_time'] = prepTimeTextController.value.text.trim();
    request.fields['cook_time'] = cookTimeTextController.value.text.trim();
    request.fields['servings'] = servingsTextController.value.text.trim();
    request.fields['tags'] = tagsTextController.value.text.trim();
    request.fields['is_premium'] = isPremium.value ? '1' : '0';
    request.fields['difficulty'] = difficulty.value?.name ?? 'easy';

    // Add ingredients[]
    for (int i = 0; i < ingredients.length; i++) {
      final text = ingredients[i].ingredients.value.text.trim();
      if (text.isNotEmpty) {
        request.fields['ingredients[$i]'] = text;
      }
    }

    // Add instructions[]
    for (int i = 0; i < instructions.length; i++) {
      final text = instructions[i].instructions.value.text.trim();
      if (text.isNotEmpty) {
        request.fields['instructions[$i]'] = text;
      }
    }

    // Add image if selected
    if (recipePlanImage.value != null) {
      request.files.add(await http.MultipartFile.fromPath('image', recipePlanImage.value!.path));
    }

    return request;
  }

  Future<bool> createEditRecipeAPI(http.MultipartRequest data) async {
    final token = storageService.getAuthToken();
    print(data);
    try {
      isLoading.value = true;
      final response = await httpNetworkService. multiPartRequest(
        isEditMode.value ==true? ApiConstants. baseUrl+ApiConstants. updateCoachRecipes: ApiConstants. baseUrl+ApiConstants.createCoachRecipes,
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



  // --------------------- Ingredient Methods ---------------------
  void addIngredients() => ingredients.add(IngredientsItem());
  void removeIngredients(int index) {
    if (index >= 0 && index < ingredients.length) ingredients.removeAt(index);
  }

  // --------------------- Instruction Methods ---------------------
  void addInstructions() => instructions.add(InstructionsItem());
  void removeInstructions(int index) {
    if (index >= 0 && index < instructions.length) instructions.removeAt(index);
  }

  // --------------------- Switch ---------------------
  void togglePremium(bool value) => isPremium.value = value;

  @override
  void onClose() {
    // Dispose controllers
    [
      titleTextController,
      descriptionTextController,
      caloriesTextController,
      proteinTextController,
      carbsTextController,
      fatTextController,
      prepTimeTextController,
      cookTimeTextController,
      servingsTextController,
      tagsTextController,
    ].forEach((ctrl) => ctrl.value.dispose());
    super.onClose();
  }
}

// --------------------- Helper Classes ---------------------
class IngredientsItem {
  Rx<TextEditingController> ingredients = TextEditingController().obs;
  IngredientsItem({String? initialValue}) {
    ingredients.value.text = initialValue ?? '';
  }
}

class InstructionsItem {
  Rx<TextEditingController> instructions = TextEditingController().obs;
  InstructionsItem({String? initialValue}) {
    instructions.value.text = initialValue ?? '';
  }
}
