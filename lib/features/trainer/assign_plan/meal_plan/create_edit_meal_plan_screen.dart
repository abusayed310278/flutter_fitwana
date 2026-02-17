import 'dart:io';
import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_app_button.dart';
import 'package:fitwnata_app/core/components/custom_image_picker.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/meal_plan/controller/create_edit_meal_plan_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/meal_plan/controller/meal_plan_list_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/recipe_plan/controller/recipe_list_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/recipe_plan/model/recipe_list_model.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/recipe_plan/recipe_list_screen.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class CreateEditMealPlanScreen extends GetView<CreateEditMealPlanController> {
  const CreateEditMealPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: appText(
          controller.isEditMode.value == true? LangKeys.edit.tr.capitalize.toString():     LangKeys.createMealPlan.tr.capitalize.toString(),
          fontWeight: FontWeight.w700,
          fontSize: 22,
          color: AppColors.black,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            controller.isEditMode.value == true?SizedBox():    Column(
              children: [
                SizedBox(height: 10,),
                appButton(LangKeys.createRecipe.tr.capitalize.toString(),onTap: () {
                  Get.toNamed(AppRoutes.createEditRecipePlan);
                },btnBoarder: Border.all(color: AppColors.backgroundColor,width: 2),btnColor: AppColors.white,txtColor: AppColors.backgroundColor,fontSize: 18),
                SizedBox(height: 5,),
                RecipeListScreen(),
              ],
            ),


            headingTitle(title: LangKeys.basicDetails.tr.capitalize.toString()),
            const SizedBox(height: 16),

            // Title Field
            _textField(
              controller: controller.titleTextController.value,
              label: LangKeys.title.tr,
              hint: "Enter meal plan title",
            ),

            const SizedBox(height: 12),
            // Dropdown for Goal
            appText("Goal", fontSize: 18, fontWeight: FontWeight.w600),
            const SizedBox(height: 6),
            Obx(() => DropdownButtonFormField<MealPlanGoal>(
              value: controller.selectedGoal.value,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide:
                    BorderSide(color: AppColors.kLightGreyColor)),
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              hint: const Text("Select goal"),
              items: MealPlanGoal.values.map((goal) {
                return DropdownMenuItem(
                  value: goal,
                  child: Text(formatGoalName(goal.name)),
                );
              }).toList(),
              onChanged: controller.setGoal,
            )),
            const SizedBox(height: 12),

            // Description Field
            _textField(
              controller: controller.descriptionTextController.value,
              label: LangKeys.description.tr,
              hint: "Enter meal plan description",
              maxLines: 4,
            ),

            const SizedBox(height: 12),
            headingTitle(title: LangKeys.planDetails.tr.capitalize.toString()),
            const SizedBox(height: 16),
            // Duration Field
            _textField(
              controller: controller.durationTextController.value,
              label: LangKeys.duration.tr,
              hint: "Enter duration (in days)",
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^[1-9]\d*$')),

              ],
            ),

            const SizedBox(height: 12),

            // Total Calories Field
            _textField(
              controller: controller.totalCaloriesTextController.value,
              label: LangKeys.totalCalories.tr,
              hint: "Enter total calories",
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^[1-9]\d*$')),

              ],
            ),

            const SizedBox(height: 20),
            // Dropdown for Difficulty
            appText("Difficulty", fontSize: 18, fontWeight: FontWeight.w600),
            const SizedBox(height: 6),
            Obx(() => DropdownButtonFormField<MealPlanDifficulty>(
              value: controller.selectedDifficulty.value,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide:
                    BorderSide(color: AppColors.kLightGreyColor)),
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              hint: const Text("Select difficulty"),
              items: MealPlanDifficulty.values.map((diff) {
                return DropdownMenuItem(
                  value: diff,
                  child: Text(diff.name.capitalizeFirst!),
                );
              }).toList(),
              onChanged: controller.setDifficulty,
            )),

            const SizedBox(height: 20),
            headingTitle(title: LangKeys.imageAndOptions.tr.capitalize.toString()),
            const SizedBox(height: 16),
            // Image Picker Placeholder

            appText("Meal Plan Image", fontSize: 18, fontWeight: FontWeight.w600),
            const SizedBox(height: 8),
            Obx(() {
              final hasLocalFile = controller.mealPlanImage.value != null &&
                  controller.mealPlanImage.value!.path.isNotEmpty;
              final hasNetworkImage = controller.networkMealPlanImage.value != null &&
                  controller.networkMealPlanImage.value!.isNotEmpty;

              final ImageProvider imageProvider = hasLocalFile
                  ? FileImage(controller.mealPlanImage.value!)
                  : hasNetworkImage
                  ? NetworkImage(controller.networkMealPlanImage.value!)
                  : const AssetImage("assets/images/image_upload.png");

              return GestureDetector(
                onTap: () {
                  if (hasLocalFile || hasNetworkImage) {
                    Get.to(() => FullScreenImagePage(imageProvider: imageProvider));
                  } else {
                    pickImage(context).then((file) {
                      if (file != null && file.isAbsolute) {
                        controller.mealPlanImage.value = file;
                      }
                    });
                  }
                },
                child: Stack(
                  children: [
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
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: InkWell(
                        onTap: () async {
                          File? imageFile = await pickImage(context);
                          if (imageFile != null && imageFile.isAbsolute) {
                            controller.mealPlanImage.value = imageFile;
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




            const SizedBox(height: 16),
            // Switch for Premium

            Obx(() => SwitchListTile(
              title: appText(
                "Mark as Premium",
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
              value: controller.isPremium.value,
              activeColor: AppColors.appColor,
              onChanged: controller.togglePremium,
            )),

            const SizedBox(height: 40),
            headingTitle(title: "Meal Assignments"),
            const SizedBox(height: 12),

            Obx(() {
              final assignments = controller.mealAssignments;
              return Column(
                children: [
                  ...List.generate(assignments.length, (index) {
                    final item = assignments[index];
                    return Card(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Recipe dropdown
                            Obx(() {
                              final recipes = Get.find<RecipeListController>().recipeListModel.value.data ?? [];
                              return DropdownButton<RecipeListData>(
                                isExpanded: true,
                                value: item.selectedRecipe.value,
                                hint: const Text("Select Recipe"),
                                items: recipes.map((recipe) {
                                  return DropdownMenuItem(
                                    value: recipe,
                                    child: Text(recipe.title ?? ''),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  item.selectedRecipe.value = value;
                                },
                              );
                            }),
                            const SizedBox(height: 8),

                            // Day of Week
                            TextField(
                              controller: item.dayOfWeekController,
                              keyboardType: TextInputType.number,

                              inputFormatters: [
                                FilteringTextInputFormatter.allow(RegExp(r'^[1-7]$')), // ✅ only 1–7 allowed
                                LengthLimitingTextInputFormatter(1), // prevents multi-digit numbers
                              ],
                              decoration: const InputDecoration(
                                labelText: "Day of Week (1–7)",
                                hintText: "Enter a number from 1 to 7",
                              ),
                            ),
                            const SizedBox(height: 8),

                            // ✅ Meal Type Dropdown
                            Obx(() {
                              return DropdownButton<MealType>(
                                isExpanded: true,
                                value: item.selectedMealType.value,
                                hint: const Text("Select Meal Type"),
                                items: MealType.values.map((type) {
                                  return DropdownMenuItem(
                                    value: type,
                                    child: Text(type.name.capitalizeFirst ?? ''),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  item.selectedMealType.value = value;
                                },
                              );
                            }),
                            const SizedBox(height: 8),

                            // Remove Button
                            Align(
                              alignment: Alignment.centerRight,
                              child: IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => controller.removeMealAssignment(index),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  // Add new assignment button
                  const SizedBox(height: 10),
                  appButton(
                    "Assign Recipe",
                    btnColor: AppColors.white,
                    btnBoarder: Border.all(color: AppColors.appColor),
                    txtColor: AppColors.appColor,
                    onTap: () => controller.addMealAssignment(),
                  ),
                ],
              );
            }),

            const SizedBox(height: 8),

          ],
        ),
      ),
      bottomNavigationBar:  Obx(() {
        return controller.isLoading.value ==true?Center(child: CircularProgressIndicator(color: AppColors.circularProgressColor,),):appButton( controller.isEditMode.value == true?LangKeys.saveMealPlan.tr.capitalize.toString():LangKeys.createMealPlan.tr.capitalize.toString(),
          onTap: () async{
            final data =await controller.createEditMealPlanFormData(controller.isEditMode.value ==true? ApiConstants. baseUrl+ApiConstants. updateCoachMealPlans: ApiConstants.baseUrl+ApiConstants.createCoachMealPlans);
            print(data!.fields);
            bool isCreated =await controller.createEditMealPlanAPI(data);
            if(isCreated==true){
              Get.find<MealPlanListController>().mealPlanListAPI({});
              Get.close(1);

            }
          },

          margin: EdgeInsets.only(left: 14,right: 14,bottom: 24),
          setSize: true,
          fontSize: 18,
          height: 50,
          width: Get.width,
          txtColor: AppColors.white,
          btnColor: AppColors.backgroundColor,

        );
      },)
    );
  }

  /// Heading Section
  Widget headingTitle({String? title}) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        appText(title.toString(), fontSize: 24, fontWeight: FontWeight.w700),
        const SizedBox(height: 3),
        Divider(color: AppColors.black),
      ],
    );
  }

  /// Text Field Builder
  Widget _textField({
    required TextEditingController controller,
    required String label,
    required String hint,
    List<TextInputFormatter>? inputFormatters,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        appText(label, fontWeight: FontWeight.w600, fontSize: 18),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.kLightGreyColor),
            ),
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
        ),
      ],
    );
  }
  String formatGoalName(String name) {
    final spaced = name.replaceAllMapped(
      RegExp(r'([a-z])([A-Z])'),
          (match) => '${match.group(1)} ${match.group(2)}',
    );
    return spaced[0].toUpperCase() + spaced.substring(1).toLowerCase();
  }

}
