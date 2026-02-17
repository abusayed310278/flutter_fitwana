import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/exercise_plan/controller/exercise_list_controller.dart';

import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class ExerciseListScreen extends GetView<ExerciseListController> {
  const ExerciseListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

      appText(LangKeys.exercises.tr.capitalize.toString(),
          color: AppColors.kPrimaryColor,
          fontSize: 24,
          fontWeight: FontWeight.w700),
      Obx(() {
        if(controller.isLoading.value){
          return Center(child: CircularProgressIndicator(color: AppColors.circularProgressColor,),);
        }
        if(controller.coachExerciseListModel.value.data==null||controller.coachExerciseListModel.value.data!.isEmpty){
          return Center(child: appText("No Exercise Found!"),);
        }
        final itemCount = controller.coachExerciseListModel.value.data?.length;
        double listHeight;
        if (itemCount == 0) {
          listHeight = context.height / 100 * 1; // fallback if no items
        } else if (itemCount! <= 4) {
          // Gradual increase up to 4
          listHeight = context.height / 100 * (26 + (itemCount - 1) * 10);
        } else {
          // Fixed after 4
          listHeight = context.height / 100 * 50;
        }
        return SizedBox(
          height:listHeight,
          width: context.width,
          child: SingleChildScrollView(
            child: Column(
              children: List.generate(itemCount!, (index) {
                final exercise = controller.coachExerciseListModel.value.data![index];
                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: AppColors.white,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      Get.toNamed(AppRoutes.createEditExercise,
                          arguments: exercise);
                      },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Left section
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                appText(
                                  "${exercise.name}",
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.black,
                                  maxLines: 2,
                                ),
                                const SizedBox(height: 6),
                                appText(
                                  "${LangKeys.description.tr.capitalize.toString()}: ${exercise.description}" ?? 'No description available',
                                  fontSize: 14,
                                  color: AppColors.black,
                                  maxLines: 2,
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 10,
                                  runSpacing: 4,
                                  children: [
                                    // _infoChip("🔥 Difficulty", exercise.difficulty ?? "-"),
                                    exercise.equipmentNeeded==null|| exercise.equipmentNeeded!.isEmpty?SizedBox(): _infoChip("⚙️ Equipment", exercise.equipmentNeeded ?? "-"),
                                    exercise.caloriesPerRepOrSecond==null|| exercise.caloriesPerRepOrSecond!.isEmpty?SizedBox():_infoChip("⚡ Calories", "${exercise.caloriesPerRepOrSecond ?? 0} / rep"),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 8),

                          // Right arrow
                          Container(
                            decoration: BoxDecoration(
                              color: AppColors.kPrimaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.all(6),
                            child: Icon(
                              Icons.arrow_forward_ios,
                              size: 18,
                              color: AppColors.kPrimaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },),
            ),
          ),
        );
      })
    ],);
  }
  Widget _infoChip(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          appText("$label: ", fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black87),
          Expanded(child: appText(value, fontSize: 13, color: Colors.black54,maxLines: 5)),
        ],
      ),
    );
  }


}
