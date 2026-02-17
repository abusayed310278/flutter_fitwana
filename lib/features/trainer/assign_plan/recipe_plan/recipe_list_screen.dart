import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/recipe_plan/controller/recipe_list_controller.dart';

import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RecipeListScreen extends GetView<RecipeListController> {
  const RecipeListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

      appText(LangKeys.recipes.tr.capitalize.toString(),
          color: AppColors.kPrimaryColor,
          fontSize: 24,
          fontWeight: FontWeight.w700),

      Obx(() {
        if(controller.isLoading.value ==true){
          return Center(child: CircularProgressIndicator(color: AppColors.circularProgressColor,),);

        }
        if(controller.recipeListModel.value.data==null||controller.recipeListModel.value.data!.isEmpty){
          return Center(child: appText("No Recipes Found!"),);
        }
        final itemCount = controller.recipeListModel.value.data!.length;
        double listHeight;
        if (itemCount == 0) {
          listHeight = context.height / 100 * 1; // fallback if no items
        } else if (itemCount <= 4) {
          // Gradual increase up to 4
          listHeight = context.height / 100 * (18 + (itemCount - 1) * 10);
        } else {
          // Fixed after 4
          listHeight = context.height / 100 * 50;
        }
        return SizedBox(
          height: listHeight,
          width: context.width,
          child: SingleChildScrollView(
            child: Column(
              children: List.generate(itemCount, (index) {
                final recipePlan = controller.recipeListModel.value.data![index];

                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: AppColors.white,
                  child: InkWell(
                    onTap: () {
                      Get.toNamed(AppRoutes.createEditRecipePlan,
                          arguments: recipePlan);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Row(

                        children: [
                          Expanded(flex: 1,
                            child: Container(height: context.height / 100 * 10,
                              decoration: BoxDecoration(image: DecorationImage(
                                image:recipePlan.imageUrl ==null? AssetImage("assets/images/profile.jpg"):NetworkImage(recipePlan.imageUrl.toString()),
                                fit: BoxFit.cover,),
                                  borderRadius: BorderRadius.circular(14)),
                            ),
                          ),
                          SizedBox(width: 5,),
                          Expanded(flex: 3,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                appText(recipePlan.title.toString(), fontSize: 18, maxLines: 2),
                                recipePlan.description==null?SizedBox():  appText(recipePlan.description.toString(), fontSize: 14, maxLines: 2),
                              ],
                            ),
                          ),
                          Expanded(flex: 0,
                              child: Icon(Icons.arrow_forward_ios, size: 18,))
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
}
