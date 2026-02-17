import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_app_button.dart';
import 'package:fitwnata_app/core/components/custom_profile_widget.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/exercise_plan/controller/exercise_list_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/meal_plan/controller/meal_plan_list_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/recipe_plan/controller/recipe_list_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/workout_plan/controller/workout_list_controller.dart';
import 'package:fitwnata_app/features/trainer/trainer_dashboard/controller/trainer_dashboard_controller.dart';
import 'package:fitwnata_app/features/trainer/trainer_dashboard/widgets/clients_progress_screen.dart';
import 'package:fitwnata_app/features/trainer/trainer_dashboard/widgets/dashboard_stat_card.dart';
import 'package:fitwnata_app/features/trainer/trainer_dashboard/widgets/quick_action.dart';
import 'package:fitwnata_app/features/trainer/trainer_dashboard/widgets/todays_schedule/todays_schedule_widget.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TrainerDashboard extends GetView<TrainerDashboardController> {
  const TrainerDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: AppColors.white,
        toolbarHeight: context.height/100 *10,
        leading: Obx(() {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child:   controller.coachInformationModel.value.data==null?Center(child: CircularProgressIndicator(color: AppColors.circularProgressColor,),):customProfileWidget(


              image: controller.coachInformationModel.value.data!.profilePhotoUrl==null||controller.coachInformationModel.value.data!.profilePhotoUrl!.isEmpty? AssetImage("assets/images/profile.jpg"):NetworkImage(controller.coachInformationModel.value.data!.profilePhotoUrl.toString()),
            onTap: () {
              Get.toNamed(AppRoutes.coachProfile,arguments: controller.coachInformationModel.value);
            },

            ),
          );
        }),
        title: Obx(() {
          return Column(
            children: [
              appText(
                  LangKeys.welcome.tr.capitalize.toString(),
                  color: AppColors.black,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,),
              appText(
                  controller.coachInformationModel.value.data == null
                      ? ""
                      : controller.coachInformationModel.value.data!.displayName
                      .toString(),
                  color: AppColors.black,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,maxLines: 2),
            ],
          );
        }),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Obx(() {
            if (controller.isLoading.value == true) {
              return Center(child: CircularProgressIndicator(
                color: AppColors.circularProgressColor,),);
            }
            return Column(children: [
              Obx(() {
                if (controller.trainerDashboardModel.value.stats == null) {
                  return appText("No Stats Found");
                }
                final stat = controller.trainerDashboardModel.value.stats!;
                return GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: [
                    DashboardStatCard(
                      title: LangKeys.activeClients.tr.capitalize.toString(),
                      value: stat.activeClients,
                      backgroundColor: AppColors.backgroundLightGreen,
                      progressColor: AppColors.backgroundDarkGreen,
                    ),
                    DashboardStatCard(
                      title: LangKeys.appointments.tr.capitalize.toString(),
                      value: stat.appointments,
                      backgroundColor: AppColors.backgroundLightGreen2,
                      progressColor: AppColors.backgroundMildGreen,
                    ),
                    DashboardStatCard(
                      title: LangKeys.newThisMonth.tr.capitalize.toString(),
                      value: stat.newThisMonth,
                      backgroundColor: AppColors.backgroundLightOrange,
                      progressColor: AppColors.backgroundDarkOrange,
                    ),
                    DashboardStatCard(
                      title: LangKeys.totalClients.tr.capitalize.toString(),
                      value: stat.totalClients,
                      backgroundColor: AppColors.backgroundLightPurple,
                      progressColor: AppColors.backgroundDarkPurple,
                    ),
                  ],
                );
              }),
              // SizedBox(height: 10,),
              // appButton(LangKeys.createPlan.tr.capitalize.toString(),
              //     onTap: () {
              //     },
              //     fontSize: 18,
              //     btnColor: AppColors.backgroundColor,
              //     txtColor: AppColors.white
              // ),
              SizedBox(height: 10,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  appText(
                    LangKeys.quickActions.tr.capitalize.toString(),
                    fontSize: 24,
                    color: AppColors.black,
                  ),
                  const SizedBox(height: 5),

                  /// Quick Action Buttons Row
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        QuickActionItem(
                          backgroundColor: AppColors.backgroundDarkGreen,
                          // Light green
                          icon: Icons.create,
                          title: LangKeys.createPlan.tr.capitalize.toString(),
                          iconColor: AppColors.white,
                          textColor: AppColors.white,
                          onTap: () {
                            Get.toNamed(AppRoutes.assignPlan);
                          },
                        ),
                        const SizedBox(width: 12),

                        QuickActionItem(
                          backgroundColor: const Color(0xFFD4F2E8),
                          // Light green
                          icon: Icons.fitness_center,
                          title: LangKeys.newWorkout.tr.capitalize.toString(),
                          iconColor: AppColors.backgroundDarkGreen,
                          textColor: AppColors.backgroundDarkGreen,
                          onTap: () {
                            Get.toNamed(AppRoutes.assignPlan);
                            Get.put(WorkoutListController());
                            Get.put(MealPlanListController());
                            Get.put(ExerciseListController());
                            Get.put(RecipeListController());

                            Get.toNamed(AppRoutes.createEditWorkout);
                          },
                        ),
                        const SizedBox(width: 12),
                        QuickActionItem(
                          backgroundColor: const Color(0xFFFFE8DF),
                          // Light orange
                          icon: Icons.restaurant_menu,
                          title: LangKeys.mealPlan.tr.capitalize.toString(),
                          iconColor: AppColors.backgroundDarkOrange,
                          textColor: AppColors.backgroundDarkOrange,
                          onTap: () {
                            Get.toNamed(AppRoutes.assignPlan);
                            Get.put(WorkoutListController());
                            Get.put(MealPlanListController());
                            Get.put(ExerciseListController());
                            Get.put(RecipeListController());

                            Get.toNamed(AppRoutes.createEditMealPlan);
                          },
                        ),
                        const SizedBox(width: 12),
                        QuickActionItem(
                          backgroundColor: AppColors.backgroundLightGreen,
                          // Light orange
                          icon: Icons.sports_gymnastics_sharp,
                          title: LangKeys.createExcerise.tr.capitalize
                              .toString(),
                          iconColor: AppColors.backgroundDarkGreen,
                          textColor: AppColors.backgroundDarkGreen,
                          onTap: () {
                            Get.toNamed(AppRoutes.assignPlan);
                            Get.put(WorkoutListController());
                            Get.put(MealPlanListController());
                            Get.put(RecipeListController());
                            Get.put(ExerciseListController());

                            Get.toNamed(AppRoutes.createEditWorkout);
                            Get.toNamed(AppRoutes.createEditExercise);


                          },
                        ),
                        const SizedBox(width: 12),
                        QuickActionItem(
                          backgroundColor: Colors.yellow.shade100,
                          // Light orange
                          icon: Icons.receipt_long,
                          title: LangKeys.createRecipe.tr.capitalize.toString(),
                          iconColor: Colors.redAccent,
                          textColor: Colors.redAccent,
                          onTap: () {
                            Get.toNamed(AppRoutes.assignPlan);
                            Get.put(WorkoutListController());
                            Get.put(MealPlanListController());
                            Get.put(ExerciseListController());
                            Get.put(RecipeListController());

                            Get.toNamed(AppRoutes.createEditMealPlan);
                            Get.toNamed(AppRoutes.createEditRecipePlan);

                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start, children: [
                appText(LangKeys.activeClients.tr.capitalize.toString(),
                  fontSize: 24,
                  color: AppColors.black,
                ),
                SizedBox(height: 5,),

                Obx(() {
                  if (controller.trainerDashboardModel.value.activeClients ==
                      null || controller.trainerDashboardModel.value
                      .activeClients!.isEmpty) {
                    return SizedBox(width: Get.width,
                        child: Center(child: appText(
                          LangKeys.noActiveClients.tr.capitalize.toString(),
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: AppColors.appColor,)));
                  }
                  return ClientsProgressScreen(clients: controller
                      .trainerDashboardModel.value.activeClients!,);
                })
              ],),
              SizedBox(height: 10,),

              Obx(() {
                if (controller.trainerDashboardModel.value.todaySchedule ==
                    null ||
                    controller.trainerDashboardModel.value.todaySchedule!
                        .isEmpty) {
                  return Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      appText(
                        LangKeys.todaysSchedule.tr.capitalize.toString(),
                        fontSize: 24,
                        color: AppColors.black,
                      ),
                      const SizedBox(height: 5),
                      SizedBox(width: context.width,
                        child: Center(
                          child: appText(LangKeys.noScheduleToday.tr.capitalize.toString(), fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: AppColors.appColor),
                        ),
                      ),
                    ],
                  );
                }
                return TodaysScheduleWidget(todaySchedule:controller.trainerDashboardModel.value.todaySchedule!);
              })

            ],);
          }),
        ),
      ),
    );
  }
}
