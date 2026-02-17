import 'dart:io';
import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_app_button.dart';
import 'package:fitwnata_app/core/components/custom_image_picker.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/recipe_plan/controller/recipe_list_controller.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/recipe_plan/controller/create_edit_recipe_plan_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class CreateEditRecipePlanScreen extends GetView<CreateEditRecipePlanController> {
  const CreateEditRecipePlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: appText(
          controller.isEditMode.value == true?LangKeys.edit.tr.capitalize.toString() :  LangKeys.createRecipePlan.tr.capitalize.toString(),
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

            const SizedBox(height: 10),

            /// ---------- BASIC DETAILS ----------
            headingTitle(title: LangKeys.basicDetails.tr.capitalize.toString()),
            const SizedBox(height: 16),

            _textField(
              controller: controller.titleTextController.value,
              label: LangKeys.title.tr,
              hint: "Enter recipe title",
            ),
            const SizedBox(height: 12),

            _textField(
              controller: controller.descriptionTextController.value,
              label: LangKeys.description.tr,
              hint: "Enter recipe description",
              maxLines: 4,
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _textField(
                    controller: controller.caloriesTextController.value,
                    label: "Calories",
                    hint: "e.g. 250",
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^[1-9]\d*$')),

                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _textField(
                    controller: controller.proteinTextController.value,
                    label: "Protein (g)",
                    hint: "e.g. 20",
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^[1-9]\d*$')),

                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _textField(
                    controller: controller.carbsTextController.value,
                    label: "Carbs (g)",
                    hint: "e.g. 30",
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^[1-9]\d*$')),

                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _textField(
                    controller: controller.fatTextController.value,
                    label: "Fat (g)",
                    hint: "e.g. 10",
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^[1-9]\d*$')),

                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// ---------- PLAN DETAILS ----------
            headingTitle(title: LangKeys.planDetails.tr.capitalize.toString()),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: _textField(
                    controller: controller.prepTimeTextController.value,
                    label: "Prep Time (min)",
                    hint: "e.g. 10",
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^[1-9]\d*$')),

                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _textField(
                    controller: controller.cookTimeTextController.value,
                    label: "Cook Time (min)",
                    hint: "e.g. 20",
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^[1-9]\d*$')),

                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            _textField(
              controller: controller.servingsTextController.value,
              label: "Servings",
              hint: "e.g. 2",
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^[1-9]\d*$')),

              ],
            ),
            const SizedBox(height: 12),

            _textField(
              controller: controller.tagsTextController.value,
              label: "Tags",
              hint: "Comma separated tags (e.g. Healthy, Vegan)",
            ),

            const SizedBox(height: 20),

            /// ---------- DIFFICULTY ----------
            appText("Difficulty", fontSize: 18, fontWeight: FontWeight.w600),
            const SizedBox(height: 6),
            Obx(() => DropdownButtonFormField<MealPlanDifficulty>(
              value: controller.difficulty.value,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: AppColors.kLightGreyColor)),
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
              onChanged: (val) => controller.difficulty.value = val,
            )),
            const SizedBox(height: 20),

            /// ---------- IMAGE PICKER ----------
            headingTitle(title: LangKeys.imageAndOptions.tr.capitalize.toString()),
            const SizedBox(height: 16),

            appText("Recipe Image", fontSize: 18, fontWeight: FontWeight.w600),
            const SizedBox(height: 8),
            Obx(() {
              final hasLocalFile = controller.recipePlanImage.value != null &&
                  controller.recipePlanImage.value!.path.isNotEmpty;
              final hasNetworkImage = controller.networkRecipePlanImage.value != null &&
                  controller.networkRecipePlanImage.value!.isNotEmpty;

              final ImageProvider imageProvider = hasLocalFile
                  ? FileImage(controller.recipePlanImage.value!)
                  : hasNetworkImage
                  ? NetworkImage(controller.networkRecipePlanImage.value!)
                  : const AssetImage("assets/images/image_upload.png");

              return GestureDetector(
                onTap: () {
                  if (hasLocalFile || hasNetworkImage) {
                    // 👇 Open fullscreen if image exists
                    Get.to(() => FullScreenImagePage(imageProvider: imageProvider));
                  } else {
                    // 👇 If no image, open picker
                    pickImage(context).then((file) {
                      if (file != null && file.isAbsolute) {
                        controller.recipePlanImage.value = file;
                        controller.networkRecipePlanImage.value = null;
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
                            controller.recipePlanImage.value = imageFile;
                            controller.networkRecipePlanImage.value = null;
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

            /// ---------- PREMIUM SWITCH ----------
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

            const SizedBox(height: 20),

            /// ---------- INGREDIENTS ----------
            headingTitle(title: "Ingredients"),
            const SizedBox(height: 8),
            Obx(() => Column(
              children: [
                ...List.generate(controller.ingredients.length, (index) {
                  final item = controller.ingredients[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: item.ingredients.value,
                            decoration: InputDecoration(
                              hintText: "Enter ingredient",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.remove_circle,
                              color: Colors.redAccent),
                          onPressed: () =>
                              controller.removeIngredients(index),
                        ),
                      ],
                    ),
                  );
                }),
                TextButton.icon(
                  onPressed: controller.addIngredients,
                  icon: const Icon(Icons.add_circle, color: Colors.green),
                  label: const Text("Add Ingredient"),
                ),
              ],
            )),

            const SizedBox(height: 20),

            /// ---------- INSTRUCTIONS ----------
            headingTitle(title: "Instructions"),
            const SizedBox(height: 8),
            Obx(() => Column(
              children: [
                ...List.generate(controller.instructions.length, (index) {
                  final item = controller.instructions[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: item.instructions.value,
                            decoration: InputDecoration(
                              hintText: "Enter instruction step",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.remove_circle,
                              color: Colors.redAccent),
                          onPressed: () =>
                              controller.removeInstructions(index),
                        ),
                      ],
                    ),
                  );
                }),
                TextButton.icon(
                  onPressed: controller.addInstructions,
                  icon: const Icon(Icons.add_circle, color: Colors.green),
                  label: const Text("Add Instructions"),
                ),
              ],
            )),

            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: Obx(() {
        return  controller.isLoading.value ==true?Center(child: CircularProgressIndicator(color: AppColors.circularProgressColor,),): appButton(
          controller.isEditMode.value == true?  LangKeys.saveRecipePlan.tr.capitalize.toString():LangKeys.createRecipePlan.tr.capitalize.toString(),
          onTap: () async {
            final data = await controller.createEditRecipeFormData(
              controller.isEditMode.value == true
                  ? ApiConstants.baseUrl + ApiConstants.updateCoachRecipes
                  : ApiConstants.baseUrl + ApiConstants.createCoachRecipes,
            );

            bool isCreated = await controller.createEditRecipeAPI(data);

            if (isCreated == true) {
              Get.find<RecipeListController>().recipeListAPI({});
              Get.close(1);
            }
          },

          margin: const EdgeInsets.only(left: 14, right: 14, bottom: 24),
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

  /// ---------- Section Heading ----------
  Widget headingTitle({String? title}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        appText(title.toString(),
            fontSize: 24, fontWeight: FontWeight.w700),
        const SizedBox(height: 3),
        Divider(color: AppColors.black),
      ],
    );
  }

  /// ---------- Reusable TextField ----------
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
}
