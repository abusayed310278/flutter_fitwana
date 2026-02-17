import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/exercise_plan/controller/create_edit_exercise_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/exercise_plan/controller/exercise_list_controller.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class CreateEditExerciseScreen extends GetView<CreateEditExerciseController> {
  const CreateEditExerciseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: appText(
            controller.isEditMode.value==true?  LangKeys.edit.tr.capitalize.toString(): LangKeys.createExcerise.tr.capitalize.toString(),
          fontWeight: FontWeight.w700,
          fontSize: 22,
          color: AppColors.black,
        ),
        centerTitle: true,
      ),
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField(
              label: "Exercise Name",
              controller: controller.exerciseNameTextController.value,
            ),
            const SizedBox(height: 12),

            _buildTextField(
              label: "Description",
              controller: controller.descriptionTextController.value,
              maxLines: 4,
            ),
            const SizedBox(height: 12),

            _buildTextField(
              label: "YouTube Video Link",
              controller: controller.youtubeVideoLinkUrlTextController.value,
            ),
            const SizedBox(height: 12),

            _buildTextField(
              label: "Equipment Needed",
              controller: controller.equipmentNeededTextController.value,
            ),
            const SizedBox(height: 12),

            _buildTextField(
              label: "Calories Burned",
              controller: controller.caloriesBurnedTextController.value,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^[1-9]\d*$')),
              ]
            ),
            const SizedBox(height: 20),

            // ---------------- INSTRUCTIONS SECTION ----------------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                appText(
                  "Instructions",
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
                IconButton(
                  onPressed: controller.addInstructions,
                  icon: const Icon(Icons.add_circle, color: Colors.green),
                )
              ],
            ),
            const SizedBox(height: 8),
            Obx(() => Column(
              children: List.generate(
                controller.instructions.length,
                    (index) {
                  final item = controller.instructions[index];
                  return _buildInstructionCard(index, item);
                },
              ),
            )),
            const SizedBox(height: 25),

            // ---------------- TIPS SECTION ----------------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                appText(
                  "Tips",
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
                IconButton(
                  onPressed: controller.addTips,
                  icon: const Icon(Icons.add_circle, color: Colors.green),
                )
              ],
            ),
            const SizedBox(height: 8),
            Obx(() => Column(
              children: List.generate(
                controller.tips.length,
                    (index) {
                  final item = controller.tips[index];
                  return _buildTipsCard(index, item);
                },
              ),
            )),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: Obx(() {
        return   controller.isLoading.value ==true?Center(child: CircularProgressIndicator(color: AppColors.circularProgressColor,),):Padding(
          padding: const EdgeInsets.all(16.0),
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: controller.isLoading.value ==true?Center(child: CircularProgressIndicator(color: AppColors.circularProgressColor,),):ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.backgroundDarkGreen,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: ()async {
                final data =await controller.createEditExerciseFormData(controller.isEditMode.value ==true? ApiConstants. baseUrl+ApiConstants. updateCoachExercise: ApiConstants.baseUrl+ApiConstants.createCoachExercise);
                bool isCreated =await controller.createEditExerciseAPI(data!);
                if(isCreated==true){
                  Get.find<ExerciseListController>().fetchCoachExerciseListAPI();
                  Get.close(1);

                }
              },
              child: appText(
                controller.isEditMode.value==true? LangKeys.save.tr.capitalize.toString():  LangKeys.createExcerise.tr.capitalize.toString(),
                color: AppColors.white,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
        );
      },)

    );
  }

  // ----------------- Reusable TextField Widget -----------------
  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        appText(label, fontWeight: FontWeight.w500, color: AppColors.black),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          inputFormatters: inputFormatters,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.white,
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.grey),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide:
              BorderSide(color: AppColors.backgroundDarkGreen, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  // ----------------- Instruction Card -----------------
  Widget _buildInstructionCard(int index, InstructionsItem item) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            offset: const Offset(0, 1),
            blurRadius: 3,
          )
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: item.instructionController.value,
              decoration: const InputDecoration(
                hintText: "Write instruction...",
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
            onPressed: () => controller.removeInstructions(index),
          )
        ],
      ),
    );
  }

  // ----------------- Tips Card -----------------
  Widget _buildTipsCard(int index, TipsItem item) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            offset: const Offset(0, 1),
            blurRadius: 3,
          )
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: item.tipsController.value,
              decoration: const InputDecoration(
                hintText: "Write tip...",
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
            onPressed: () => controller.removeTips(index),
          )
        ],
      ),
    );
  }
}
