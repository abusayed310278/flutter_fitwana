import 'dart:io';

import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_app_button.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/exercise_plan/controller/exercise_list_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/exercise_plan/exercise_list_screen.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/exercise_plan/model/coach_exercise_list_model.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/workout_plan/controller/create_edit_workout_plan_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/workout_plan/controller/workout_list_controller.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../profile/services/custom_image_picker.dart';


class CreateEditWorkoutScreen extends GetView<CreateEditWorkoutPlanController> {
  const CreateEditWorkoutScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
      backgroundColor: AppColors.white,
        title: appText(
         controller.isEditMode.value==true?LangKeys.workouts.tr.capitalize.toString(): LangKeys.createWorkout.tr.capitalize.toString(),
          fontWeight: FontWeight.w700,
          fontSize: 22,
          color: AppColors.black,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            controller.isEditMode.value==true?SizedBox():   Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10,),
                appButton(LangKeys.createExcerise.tr.capitalize.toString(),onTap: () {
                  Get.toNamed(AppRoutes.createEditExercise);
                },btnBoarder: Border.all(color: AppColors.backgroundColor,width: 2),btnColor: AppColors.white,txtColor: AppColors.backgroundColor,fontSize: 24),
                SizedBox(height: 5,),
                ExerciseListScreen(),
                SizedBox(height: 10,),
              ],
            ),

            ///------ Create Workout -------

            controller.isEditMode.value==true?SizedBox():       Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                appText(
                  LangKeys.createWorkout.tr.capitalize.toString(),
                  fontWeight: FontWeight.w700,
                  fontSize: 22,
                  color: AppColors.black,
                ),
                SizedBox(height: 10,),
              ],
            ),

            /// --- Workout Title ---
            _buildTextField(
              label: "Workout Title",
              controller: controller.workoutTitleTextController.value,
            ),

            _buildTextField(
              label: "Duration (Minutes)",
              controller: controller.durationMinutesTextController.value,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^[1-9]\d*$')),

              ]
            ),

            _buildTextField(
              label: "Calories Burned",
              controller: controller.caloriesBurnedTextController.value,
              keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^[1-9]\d*$')),

                ]
            ),

            _buildTextField(
              label: "Description",
              controller: controller.descriptionTextController.value,
              maxLines: 3,
            ),

            // controller.isEditMode.value== true?SizedBox():
            appText("image".tr.capitalize.toString(),color: AppColors.black,),
            SizedBox(height: 10,),
            Obx(() {
              final hasLocalFile = controller.workoutImage.value != null &&
                  controller.workoutImage.value!.path.isNotEmpty;
              final hasNetworkImage = controller.networkWorkoutImage.value != null &&
                  controller.networkWorkoutImage.value!.isNotEmpty;

              final ImageProvider imageProvider = hasLocalFile
                  ? FileImage(controller.workoutImage.value!)
                  : hasNetworkImage
                  ? NetworkImage(controller.networkWorkoutImage.value!)
                  : const AssetImage("assets/images/image_upload.png");

              return GestureDetector(
                onTap: () {
                  if (hasLocalFile || hasNetworkImage) {
                    // 👇 Open fullscreen if an image exists
                    Get.to(() => FullScreenImagePage(imageProvider: imageProvider));
                  } else {
                    // 👇 If no image, open picker
                    pickImage(context).then((file) {
                      if (file != null && file.isAbsolute) {
                        controller.workoutImage.value = file;
                        controller.networkWorkoutImage.value = null;
                      }
                    });
                  }
                },
                child: Stack(
                  children: [
                    // 🖼️ Image container
                    Container(
                      height: 160,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.kLightGreyColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.kLightGreyColor),
                        image: DecorationImage(
                          image: imageProvider,
                          fit: (hasLocalFile || hasNetworkImage)
                              ? BoxFit.cover
                              : BoxFit.contain,
                        ),
                      ),
                    ),

                    // ✏️ Add/Edit button
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: InkWell(
                        onTap: () async {
                          File? imageFile = await pickImage(context);
                          if (imageFile != null && imageFile.isAbsolute) {
                            controller.workoutImage.value = imageFile;
                            controller.networkWorkoutImage.value = null;
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.edit, color: Colors.white, size: 18),
                              const SizedBox(width: 4),
                              Text(
                                (hasLocalFile || hasNetworkImage) ? "Edit" : "Add",
                                style: const TextStyle(color: Colors.white, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),



            Obx(() => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                appText("Publish Date",
                    fontWeight: FontWeight.w600, color: AppColors.black),
                const SizedBox(height: 6),
                GestureDetector(
                  onTap:controller.isEditMode.value==true?null: () async {
                    final DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: controller.selectedPublishDate.value ?? DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100),
                    );
                    if (pickedDate != null) {
                      controller.setPublishDate(pickedDate);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade400),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        appText(
                          controller.selectedPublishDate.value == null
                              ? "Select Date"
                              : "${controller.selectedPublishDate.value!.day}/${controller.selectedPublishDate.value!.month}/${controller.selectedPublishDate.value!.year}",
                          color: controller.selectedPublishDate.value == null
                              ? Colors.grey
                              : AppColors.black,
                        ),
                        const Icon(Icons.calendar_month, color: Colors.grey),
                      ],
                    ),
                  ),
                ),
              ],
            )),
       controller.isEditMode.value==true?SizedBox():     Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),

                _buildTextField(
                  label: "Tags",
                  controller: controller.tagsTextController.value,
                ),

              ],
            ),
            /// --- Dropdowns Section ---
            const SizedBox(height: 10),

         _buildDropdown<DifficultyLevel>(
              label: "Difficulty Level",
              items: DifficultyLevel.values,
              selectedValue: controller.selectedDifficulty,
              controller: controller,
            ),

           _buildDropdown<PreferencePlanType>(
              label: "Plan Type",
              items: PreferencePlanType.values,
              selectedValue: controller.selectedPlanType,
              controller: controller,
            ),

           _buildDropdown<FitnessGoals>(
              label: "Fitness Goal",
              items: FitnessGoals.values,
              selectedValue: controller.selectedFitnessGoal,
              controller: controller,
            ),

             _buildDropdown<TrainingLocation>(
              label: "Training Location",
              items: TrainingLocation.values,
              selectedValue: controller.selectedTrainingLocation,
              controller: controller,
            ),

           _buildDropdown<HealthConditions>(
              label: "Health Condition",
              items: HealthConditions.values,
              selectedValue: controller.selectedHealthCondition,
              controller: controller,
            ),

           _buildDropdown<GenderPreference>(
              label: "Gender Preference",
              items: GenderPreference.values,
              selectedValue: controller.selectedGenderPreference,
              controller: controller,
            ),

             _buildDropdown<EquipmentAvailability>(
              label: "Equipment Availability",
              items: EquipmentAvailability.values,
              selectedValue: controller.selectedEquipment,
              controller: controller,
            ),

           _buildDropdown<PreferredWorkoutTypes>(
              label: "Workout Type",
              items: PreferredWorkoutTypes.values,
              selectedValue: controller.selectedWorkoutType,
              controller: controller,
            ),

            const SizedBox(height: 20),


              appText(LangKeys.exercises.tr.capitalize.toString(), fontWeight: FontWeight.w700, fontSize: 18),
            const SizedBox(height: 10),

            Obx(() => Column(
              children: [
                // All added exercises
                ...List.generate(controller.exercises.length, (index) {
                  final item = controller.exercises[index];
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    color: AppColors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          /// --- Exercise Dropdown ---
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Obx(() => DropdownButton<CoachExerciseListData>(

                                  isExpanded: true,
                                  value: item.selectedExercise.value,
                                  hint: const Text("Select Exercise"),
                                  items: Get.find<ExerciseListController>().coachExerciseListModel.value.data!.map((e) => e,)
                                      .map((exercise) => DropdownMenuItem(
                                    value: exercise,
                                    child: Text(exercise.name ?? 'Unnamed Exercise'),
                                  ))
                                      .toList(),
                                  onChanged: (value) {
                                    item.selectedExercise.value = value;
                                  },
                                )),
                              ),

                              IconButton(
                                onPressed: () => controller.removeExercise(index),
                                icon: const Icon(Icons.delete_forever, color: Colors.red),
                              ),
                            ],
                          ),

                          const SizedBox(height: 10),

                          /// --- Order, Sets, Reps, Duration ---
                          Row(
                            children: [
                              Expanded(
                                child: _miniTextField("Order", item.orderController.value),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _miniTextField("Sets", item.setsController.value),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _miniTextField("Reps", item.repsController.value),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _miniTextField("Dur (Sec)", item.durationController.value),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }),

                /// --- Add Exercise Button ---
                Get.find<ExerciseListController>().isLoading.value?Center(child: CircularProgressIndicator(color: AppColors.circularProgressColor,),):
                Get.find<ExerciseListController>().coachExerciseListModel.value.data ==null|| Get.find<ExerciseListController>().coachExerciseListModel.value.data!.isEmpty? Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Center(child: appText("Please Create Exercise First",fontSize: 16,color: AppColors.black),),
                )  :

           Align(
                  alignment: Alignment.center,
                  child: OutlinedButton.icon(
                    onPressed: controller.addExercise,
                    icon: const Icon(Icons.add, color: AppColors.backgroundDarkGreen),
                    label: appText("Add Exercise",
                        color: AppColors.backgroundDarkGreen,
                        fontWeight: FontWeight.w600),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColors.backgroundDarkGreen, width: 1.5),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
              ],
            )),

            /// --- Save Button ---


Obx(() {
  return       controller.isLoading.value ==true?Center(child: CircularProgressIndicator(color: AppColors.circularProgressColor,),):   appButton(
    controller.isEditMode.value==true?LangKeys.save.tr.capitalize.toString():   LangKeys.createWorkout.tr.capitalize.toString(),
    onTap: () async{
      final data =await controller.createEditExerciseFormData(controller.isEditMode.value ==true? ApiConstants. baseUrl+ApiConstants. updateCoachWorkout: ApiConstants.baseUrl+ApiConstants.createCoachWorkout);
      print(data!.fields);
      bool isCreated =await controller.createEditWorkoutAPI(data);
      if(isCreated==true){
        Get.find<WorkoutListController>().fetchCoachWorkoutListAPI();
        Get.close(1);

      }
    },
    fontSize: 18,
    txtColor: AppColors.white,
    btnColor: AppColors.kPrimaryColor,

  );
},),

            SizedBox(height: 10,),
          ],
        ),
      ),
    );
  }

  /// ---------------- Helper Widgets ----------------

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
  List<TextInputFormatter>? inputFormatters,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            appText(label, fontWeight: FontWeight.w600, color: AppColors.black),
            const SizedBox(height: 6),
            TextField(
              controller: controller,
              maxLines: maxLines,
              inputFormatters:inputFormatters,
              keyboardType: keyboardType,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              ),
            ),
          ]),
    );
  }



  Widget _miniTextField(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'^[1-9]\d*$')),
      ],
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(fontSize: 13),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      ),
    );
  }

  Widget _buildDropdown<T>({
    required String label,
    required List<T> items,
    required Rx<T> selectedValue,
    required CreateEditWorkoutPlanController controller,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Obx(() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          appText(label,
              fontWeight: FontWeight.w600, color: AppColors.black),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(8)),
            child: DropdownButton<T>(
              value: selectedValue.value,
              isExpanded: true,
              underline: const SizedBox(),
              icon: const Icon(Icons.keyboard_arrow_down),
              items: items.map((T item) {
                return DropdownMenuItem<T>(
                  value: item,
                  child: Text(controller.enumToLabel(item)),
                );
              }).toList(),
              onChanged: (T? newValue) {
                if (newValue != null) selectedValue.value = newValue;
              },
            ),
          ),
        ],
      )),
    );
  }
  Widget _readOnlyDropdownLabel(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          appText(label, fontWeight: FontWeight.w600, color: AppColors.black),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade400),
              borderRadius: BorderRadius.circular(8),
              color: Colors.grey.shade100,
            ),
            child: appText(value, color: AppColors.black),
          ),
        ],
      ),
    );
  }

}