import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_profile_widget.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/assign_plan_view/controller/assign_plan_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/assign_plan_view/widgets/plan_grid_widget.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/meal_plan/mealplan_list_screen.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/workout_plan/workout_list_screen.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class AssignPlanScreen extends GetView<AssignPlanController> {
  const AssignPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: appText(LangKeys.createPlan.tr.capitalize.toString(),fontSize: 24,fontWeight: FontWeight.w700),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              QuickActionsGrid(),
              SizedBox(height: 10,),
              WorkoutListScreen(),
              SizedBox(height: 10,),
              MealPlanListScreen()
            ],
          ),
        ),
      ),
    );
  }
}
