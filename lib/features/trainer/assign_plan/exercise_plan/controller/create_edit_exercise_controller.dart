import 'package:fitwnata_app/core/components/custom_snackbar_widget.dart';
import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/exercise_plan/model/coach_exercise_list_model.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:fitwnata_app/network/data_handling.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class CreateEditExerciseController extends GetxController {
  HttpNetworkService httpNetworkService = HttpNetworkService();
  Rx<CoachExerciseListData> coachExerciseListData= CoachExerciseListData().obs;
StorageService storageService = StorageService.instance;
RxBool isLoading = false.obs;
RxBool isEditMode = false.obs;
  // --------------------- Main Fields ---------------------
  Rx<TextEditingController> exerciseNameTextController = TextEditingController().obs;
  Rx<TextEditingController> descriptionTextController = TextEditingController().obs;
  Rx<TextEditingController> youtubeVideoLinkUrlTextController = TextEditingController().obs;
  Rx<TextEditingController> equipmentNeededTextController = TextEditingController().obs;
  Rx<TextEditingController> caloriesBurnedTextController = TextEditingController().obs;

  // --------------------- Dynamic Lists ---------------------
  var instructions = <InstructionsItem>[].obs;
  var tips = <TipsItem>[].obs;

  // --------------------- Create ---------------------
  void addInstructions() => instructions.add(InstructionsItem());
  void removeInstructions(int index) {
    if (index >= 0 && index < instructions.length) instructions.removeAt(index);
  }

  void addTips() => tips.add(TipsItem());
  void removeTips(int index) {
    if (index >= 0 && index < tips.length) tips.removeAt(index);
  }
@override
  void onInit() {
    if(Get.arguments !=null){
      CoachExerciseListData fetchingSingleExerciseData = Get.arguments as CoachExerciseListData;
      coachExerciseListData.value = fetchingSingleExerciseData;
      isEditMode.value=true;
      loadExerciseData(coachExerciseListData.value);
    }

    super.onInit();
  }
  // --------------------- Load (Edit Mode) ---------------------
  void loadExerciseData(CoachExerciseListData data) {
    // 🔹 Assign simple text fields
    exerciseNameTextController.value.text = data.name ?? '';
    descriptionTextController.value.text = data.description ?? '';
    youtubeVideoLinkUrlTextController.value.text = data.videoUrl ?? '';
    equipmentNeededTextController.value.text = data.equipmentNeeded ?? '';
    caloriesBurnedTextController.value.text =
        data.caloriesPerRepOrSecond?.toString() ?? '';

    // ------------------ Instructions ------------------
    instructions.clear();

    // Make a local list variable (don’t modify data.instructions directly)
    List<String> instructionList = [];

    if (data.instructions != null) {
      if (data.instructions is String) {
        instructionList =
            (data.instructions as String).split(',').map((e) => e.trim()).toList();
      } else if (data.instructions is List) {
        instructionList = List<String>.from(data.instructions as List);
      }
    }

    for (var item in instructionList) {
      final controller = InstructionsItem();
      controller.instructionController.value.text = item;
      instructions.add(controller);
    }

    // ------------------ Tips ------------------
    tips.clear();

    List<String> tipsList = [];

    if (data.tips != null) {
      if (data.tips is String) {
        tipsList = (data.tips as String).split(',').map((e) => e.trim()).toList();
      } else if (data.tips is List) {
        tipsList = List<String>.from(data.tips as List);
      }
    }

    for (var item in tipsList) {
      final controller = TipsItem();
      controller.tipsController.value.text = item;
      tips.add(controller);
    }
  }



  // --------------------- Extract Data (For Save/Update) ---------------------

  // Map<String, dynamic> createExerciseData() {
  //   final Map<String, dynamic> data = {
  //     'name': exerciseNameTextController.value.text.trim(),
  //     'description': descriptionTextController.value.text.trim(),
  //     'video_url': youtubeVideoLinkUrlTextController.value.text.trim(),
  //     'equipment_needed': equipmentNeededTextController.value.text.trim(),
  //     'calories_per_rep_or_second': caloriesBurnedTextController.value.text.trim(),
  //   };
  //
  //   // Add instructions as array fields
  //   for (int i = 0; i < instructions.length; i++) {
  //     final text = instructions[i].instructionController.value.text.trim();
  //     if (text.isNotEmpty) {
  //       data['instructions[$i]'] = text;
  //     }
  //   }
  //
  //   // Add tips as array fields
  //   for (int i = 0; i < tips.length; i++) {
  //     final text = tips[i].tipsController.value.text.trim();
  //     if (text.isNotEmpty) {
  //       data['tips[$i]'] = text;
  //     }
  //   }
  //
  //   return data;
  // }

  Future<http.MultipartRequest?> createEditExerciseFormData(String url) async {

      // 🔹 Required field validations
      if (exerciseNameTextController.value.text.trim().isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please enter exercise name",
          isError: true,
        );
        return null;
      }
      if (descriptionTextController.value.text.trim().isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please enter exercise description",
          isError: true,
        );
        return null;
      }
      if (youtubeVideoLinkUrlTextController.value.text.trim().isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please enter YouTube video URL",
          isError: true,
        );
        return null;
      }
      if (equipmentNeededTextController.value.text.trim().isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please specify equipment needed",
          isError: true,
        );
        return null;
      }
      if (caloriesBurnedTextController.value.text.trim().isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please enter calories per rep or second",
          isError: true,
        );
        return null;
      }

      // 🔹 Instructions validation
      if (instructions.isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please add at least one instruction",
          isError: true,
        );
        return null;
      }

      bool hasValidInstruction = false;
      for (int i = 0; i < instructions.length; i++) {
        final text = instructions[i].instructionController.value.text.trim();
        if (text.isNotEmpty) {
          hasValidInstruction = true;
        }
      }
      if (!hasValidInstruction) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please fill at least one instruction text",
          isError: true,
        );
        return null;
      }

      // 🔹 Tips validation
      if (tips.isEmpty) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please add at least one tip",
          isError: true,
        );
        return null;
      }

      bool hasValidTip = false;
      for (int i = 0; i < tips.length; i++) {
        final text = tips[i].tipsController.value.text.trim();
        if (text.isNotEmpty) {
          hasValidTip = true;
        }
      }
      if (!hasValidTip) {
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: "Please fill at least one tip text",
          isError: true,
        );
        return null;
      }


    // 🔹 Create multipart request
    final request = http.MultipartRequest('POST', Uri.parse(url));

    if (isEditMode.value == true) {
      request.fields['id'] = coachExerciseListData.value.id.toString();
    }

    request.fields['name'] = exerciseNameTextController.value.text.trim();
    request.fields['description'] = descriptionTextController.value.text.trim();
    request.fields['video_url'] = youtubeVideoLinkUrlTextController.value.text.trim();
    request.fields['equipment_needed'] = equipmentNeededTextController.value.text.trim();
    request.fields['calories_per_rep_or_second'] = caloriesBurnedTextController.value.text.trim();

    // 🔹 Add instructions
    for (int i = 0; i < instructions.length; i++) {
      final text = instructions[i].instructionController.value.text.trim();
      if (text.isNotEmpty) {
        request.fields['instructions[$i]'] = text;
      }
    }

    // 🔹 Add tips
    for (int i = 0; i < tips.length; i++) {
      final text = tips[i].tipsController.value.text.trim();
      if (text.isNotEmpty) {
        request.fields['tips[$i]'] = text;
      }
    }

    return request;
  }


  Future<bool> createEditExerciseAPI(http.MultipartRequest data) async {
    final token = storageService.getAuthToken();
    print(data);
    try {
      isLoading.value = true;
      final response = await httpNetworkService. multiPartRequest(
      isEditMode.value ==true? ApiConstants. baseUrl+ApiConstants. updateCoachExercise: ApiConstants. baseUrl+ApiConstants. createCoachExercise,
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


  // --------------------- Clear (For New Create) ---------------------
  void clearAllFields() {
    exerciseNameTextController.value.clear();
    descriptionTextController.value.clear();
    youtubeVideoLinkUrlTextController.value.clear();
    equipmentNeededTextController.value.clear();
    caloriesBurnedTextController.value.clear();
    instructions.clear();
    tips.clear();
  }

  @override
  void onClose() {
    // ✅ Dispose controllers properly to avoid memory leaks
    exerciseNameTextController.value.dispose();
    descriptionTextController.value.dispose();
    youtubeVideoLinkUrlTextController.value.dispose();
    equipmentNeededTextController.value.dispose();
    caloriesBurnedTextController.value.dispose();

    for (var i in instructions) {
      i.instructionController.value.dispose();
    }
    for (var t in tips) {
      t.tipsController.value.dispose();
    }
    super.onClose();
  }
}

// --------------------- Child Models ---------------------
class InstructionsItem {
  Rx<TextEditingController> instructionController = TextEditingController().obs;
  InstructionsItem();
}

class TipsItem {
  Rx<TextEditingController> tipsController = TextEditingController().obs;
  TipsItem();
}
