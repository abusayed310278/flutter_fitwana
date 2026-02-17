import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/workout/models/today_workout_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/workout_controller.dart';
import 'workout_detail_screen.dart';

class WorkoutListScreen extends StatelessWidget {
  const WorkoutListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Initialize the workout controller
    final WorkoutController workoutController = Get.put(WorkoutController());

    // Initialize the controller and load data when this screen is accessed
    workoutController.initialize();

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Workouts'),
        backgroundColor: AppColors.kBackgroundColor,
      ),
      body: Obx(() {
        // Show loading indicator while checking subscription status
        if (workoutController.isCheckingSubscription.value) {
          return const Center(child: CircularProgressIndicator());
        }

        // Auto-redirect to subscription screen if no active subscription
        if (!workoutController.hasActiveSubscription.value &&
            workoutController.subscriptionRequired.value) {
          // Use a small delay to ensure the UI is built before navigation
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Get.toNamed(AppRoutes.subscription);
          });
          // Show loading indicator while redirecting
          return const Center(child: CircularProgressIndicator());
        }

        // Show subscription required message if needed
        if (workoutController.subscriptionRequired.value) {
          return _buildSubscriptionRequiredView(workoutController);
        }

        if (workoutController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (workoutController.todayWorkoutModel.value!.todayWorkouts!.isEmpty) {
          return const Center(
            child: Text('No workouts available'),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            workoutController.currentPage.value = 1;
            // await workoutController.loadWorkouts();
          },
          child: ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: workoutController.todayWorkoutModel.value!.todayWorkouts!.length + 1,
            itemBuilder: (context, index) {
              if (index == workoutController.todayWorkoutModel.value!.todayWorkouts!.length) {
                // Loading indicator for pagination
                if (workoutController.hasMorePages.value) {
                  // workoutController.loadMoreWorkouts();
                  return const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                return const SizedBox.shrink();
              }

              final workout = workoutController.todayWorkoutModel.value!.todayWorkouts![index].workout!;
              return _WorkoutListItem(workout: workout);
            },
          ),
        );
      }),
    );
  }

  Widget _buildSubscriptionRequiredView(WorkoutController controller) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.lock,
              size: 60,
              color:  AppColors.iconColor,
            ),
            const SizedBox(height: 20),
            Text(
              controller.subscriptionMessage.value.isEmpty
                  ? 'Premium subscription required to access this content'
                  : controller.subscriptionMessage.value,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            if (controller.currentTier.value.isNotEmpty)
              Text(
                'Current tier: ${controller.currentTier.value}',
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.kLightGreyColor,
                ),
              ),
            const SizedBox(height: 10),
            if (controller.requiredTier.value.isNotEmpty)
              Text(
                'Required tier: ${controller.requiredTier.value}',
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.kLightGreyColor,
                ),
              ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                controller.navigateToSubscription();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.backgroundColor,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                'Upgrade Subscription',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WorkoutListItem extends StatelessWidget {
  final Workout workout;

  const _WorkoutListItem({required this.workout});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: InkWell(
        onTap: () {
          // Get.toNamed(AppRoutes.workoutDetail,       arguments: {
          // "workout": todayWorkout,   // full workout object
          // "exercise": exercise       // single exercise object
          // },);
        },
        borderRadius: BorderRadius.circular(12.0),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Workout thumbnail
              // Container(
              //   width: 80,
              //   height: 80,
              //   decoration: BoxDecoration(
              //     color:AppColors.backgroundColor.withOpacity(0.1),
              //     borderRadius: BorderRadius.circular(8.0),
              //   ),
              //   child: workout.thumbnailUrl != null
              //       ? ClipRRect(
              //           borderRadius: BorderRadius.circular(8.0),
              //           child: Image.network(
              //             workout.thumbnailUrl!,
              //             fit: BoxFit.cover,
              //             errorBuilder: (context, error, stackTrace) {
              //               return const Icon(Icons.fitness_center, size: 40, color: AppColors.iconColor);
              //             },
              //           ),
              //         )
              //       : const Icon(Icons.fitness_center, size: 40, color: AppColors.iconColor),
              // ),
              const SizedBox(width: 16.0),
              // Workout details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      workout.title.toString(),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    // Text(
                    //   workout.description,
                    //   maxLines: 2,
                    //   overflow: TextOverflow.ellipsis,
                    //   style: const TextStyle(
                    //     color: AppColors.kLightGreyColor,
                    //     fontSize: 14,
                    //   ),
                    // ),
                    const SizedBox(height: 8.0),
                    Row(
                      children: [
                        _buildInfoChip(Icons.timer, '${workout.duration} min'),
                        const SizedBox(width: 8.0),
                        _buildInfoChip(Icons.local_fire_department, '${workout.caloriesBurned} cal'),
                        const SizedBox(width: 8.0),
                        // _buildLevelChip(workout.level),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.kLightGreyColor),
        const SizedBox(width: 4.0),
        Text(
          text,
          style: const TextStyle(
            color: AppColors.kLightGreyColor,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildLevelChip(String level) {
    Color color = AppColors.kLightGreyColor;
    if (level == 'beginner') {
      color = Colors.green;
    } else if (level == 'intermediate') {
      color = Colors.orange;
    } else if (level == 'advanced') {
      color = Colors.red;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        level,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}