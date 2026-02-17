// workout_screen.dart
import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_app_button.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/profile/profile_screen.dart';
import 'package:fitwnata_app/features/workout/models/today_workout_model.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart'; // <-- 1. IMPORT GET
import '../controllers/workout_controller.dart'; // Import workout controller
import '../../profile/controllers/profile_controller.dart'; // Import profile controller
import 'workout_list_screen.dart'; // Import workout list screen


class WorkoutScreen extends GetView<WorkoutController> {
  const WorkoutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      body: SafeArea(
        child: Obx(() {
          // Show loading indicator while checking subscription status
          if (controller.isCheckingSubscription.value) {
            return const Center(child: CircularProgressIndicator(
              color: AppColors.circularProgressColor,));
          }
          if (controller.isLoadingTodaysWorkout.value) {
            return Center(child: CircularProgressIndicator(
              color: AppColors.circularProgressColor,),);
          }
          // Show subscription required dialog if needed
          // Show dialog every time if user doesn't have active subscription
          if (!controller.hasActiveSubscription.value &&
              controller.isInitialized.value) {
            // Show dialog every time the screen is accessed without subscription

            // WidgetsBinding.instance.addPostFrameCallback((_) {
              // _showSubscriptionRequiredDialog(context, controller);

            // });
            return SubscribeScreen();
          }

          // Auto-redirect to subscription screen if no active subscription
          // if (!controller.hasActiveSubscription.value &&
          //     controller.subscriptionRequired.value) {
          //   // Use a small delay to ensure the UI is built before navigation
          //   WidgetsBinding.instance.addPostFrameCallback((_) {
          //     controller.navigateToSubscription();
          //   });
          //   // Show loading indicator while redirecting
          //   return const Center(child: CircularProgressIndicator(
          //     color: AppColors.circularProgressColor,));
          // }

          // Show subscription required message if needed
          if (controller.subscriptionRequired.value) {
            return _buildSubscriptionRequiredView(controller);
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),

              // ✅ Null check for todaysWorkout and its list
              if (controller.todayWorkoutModel.value.todayWorkouts==null||
              controller.todayWorkoutModel.value.todayWorkouts!.isEmpty)
                SizedBox(height: Get.height/100 *70,width: Get.width,child: Center(child: appText("No Workout Set for Today",color: AppColors.black,maxLines: 2,textAlign: TextAlign.center,fontSize: 24)))
              else
                _buildWorkoutSummaryCard(
                  controller.todayWorkoutModel.value.todayWorkouts!,
                ),
            ],
          );
        }),
      ),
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
              color: AppColors.kPrimaryColor,
            ),
            const SizedBox(height: 20),
            Text(
              controller.subscriptionMessage.value.isEmpty
                  ? LangKeys.premiumSubscriptionRequiredToAccessThisContent.tr
                  .capitalize.toString()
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
                '${LangKeys.currentTier.tr} ${controller.currentTier.value}',
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
            const SizedBox(height: 10),
            if (controller.requiredTier.value.isNotEmpty)
              Text(
                '${LangKeys.requiredTier.tr} ${controller.requiredTier.value}',
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                controller.navigateToSubscription();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.kPrimaryColor,
                padding: const EdgeInsets.symmetric(
                    horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Text(
                LangKeys.upgradeSubscription.tr,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Widget Builders ---
  Widget _buildHeader() {
    ProfileController _profileController= Get.put(ProfileController());
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Get the user's name from the profile controller
              GetX<ProfileController>(
                  init: Get.put(ProfileController()),
                  builder: (profileController) {
                    final userName = profileController.user.value?.name ??
                        LangKeys.user.tr;
                    return Text(
                        LangKeys.workoutGreeting.trParams({'name': userName}),
                        style: const TextStyle(
                            color: AppColors.kTextColorSecondary, fontSize: 16)
                    );
                  }
              ),
              const SizedBox(height: 4),
              // <-- 3. TRANSLATED TEXT
              Text(
                LangKeys.workoutTitleToday.tr,
                style: const TextStyle(
                  color: AppColors.kTextColorPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Obx(() {
            if (_profileController.isLoading.value) {
              return const CircleAvatar(
                radius: 28,
                child: CircularProgressIndicator(),
              );
            }

            // Check for avatar URL in multiple places
            String? avatarUrl;

            // First check if we have a dedicated avatar URL
            if (_profileController.avatarUrl.value.isNotEmpty) {
              avatarUrl = _profileController.avatarUrl.value;
            }
            // Then check profile avatar URL
            else if (_profileController.profile.value?.avatarUrl != null &&
                _profileController.profile.value!.avatarUrl!.isNotEmpty) {
              avatarUrl = _profileController.profile.value!.avatarUrl;
            }
            // Finally check user avatar (though it might not exist based on API)
            else if (_profileController.user.value?.profilePhotoUrl != null &&
                _profileController.user.value!.profilePhotoUrl!.isNotEmpty) {
              avatarUrl = _profileController.user.value!.profilePhotoUrl;
            }

            return GestureDetector(
              onTap: () {
                // Navigate to profile screen when avatar is tapped
                Get.to(() =>  ProfileScreen());
              },
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: kPrimaryColor.withOpacity(0.3),
                    width: 2,
                  ),
                ),
                child: CircleAvatar(
                  radius: 28,
                  backgroundImage: avatarUrl != null && avatarUrl.isNotEmpty
                      ? NetworkImage(
                      avatarUrl.startsWith('http') ? avatarUrl : 'http://https://fitw.devdioxide.com/$avatarUrl'
                  )
                      : const AssetImage('assets/images/profile.jpg') as ImageProvider,
                  onBackgroundImageError: (exception, stackTrace) {
                    // Handle network image error by rebuilding with fallback

                  },
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildWorkoutSummaryCard(List<TodayWorkouts> todayWorkouts) {
    final PageController pageController =
    PageController(viewportFraction: 1, initialPage: 0);
print('is this being printing');
    return Expanded(
      child: PageView.builder(
        controller: pageController,
        itemCount: todayWorkouts.length,
        itemBuilder: (context, index) {
          final workout= todayWorkouts[index];
          final workoutData = todayWorkouts[index].workout;
          final exercises = workoutData?.exercises ?? [];

          if (workoutData == null) return SizedBox.shrink();

          return SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 18),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- Workout Card ---
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.kPrimaryColor,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: (workoutData.imageUrl != null && workoutData.imageUrl!.isNotEmpty)
                            ? Image.network(
                          workoutData.imageUrl!,
                          width: double.infinity,
                          height: Get.height * 0.25,
                          fit: BoxFit.cover,
                          // Handle broken or blank images
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: double.infinity,
                              height: Get.height * 0.25,
                              // color: AppColors.kLightGreyColor,
                              child: Image.asset("assets/images/image_not_found.png",fit: BoxFit.cover,),
                            );
                          },
                        )
                            : Container(
                          width: double.infinity,
                          height: Get.height * 0.25,
                          color: AppColors.kLightGreyColor,
                          child: const Icon(
                            Icons.fitness_center,
                            size: 80,
                            color: Colors.white,
                          ),
                        ),
                      ),
                        appText("${workoutData.title}",color: AppColors.white,maxLines: 2000,fontSize: 24,fontWeight: FontWeight.w600),
                        const SizedBox(height: 10),
                        SizedBox(height: 10,),
                        Row(
                          children: [
                            const Icon(Icons.directions_run,
                                color: Colors.white, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              workoutData.type.toString().capitalize ??
                                  LangKeys.cardioStrength.tr,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const Spacer(),
                            _buildDifficultyIndicatorForLevel(
                              workoutData.level ??
                                  LangKeys.intermediate.tr,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              workoutData.level.toString().capitalize??
                                  LangKeys.intermediate.tr,
                              style: const TextStyle(
                                  color: Colors.white70, fontSize: 14),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            _InfoChip(
                                icon: Icons.timer_outlined,
                                text:
                                '${workoutData.duration ?? "0"} min'),
                            _InfoChip(
                                icon:
                                Icons.local_fire_department_outlined,
                                text:
                                '${workoutData.caloriesBurned ?? "0"} Cal'),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: LinearProgressIndicator(
                                  value: (todayWorkouts[index].progressPercent ?? 0) / 100, // out of 100
                                  minHeight: 8,
                                  backgroundColor: Colors.white24,
                                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              ),
                            ),
                            SizedBox(width: 10,),
                            appText("${todayWorkouts[index].progressPercent}%",fontSize: 18,color: AppColors.white)
                          ],
                        ),
                        SizedBox(height: 10,),

                        appText("${workoutData.description}",color: AppColors.white,maxLines: 2000,fontSize: 18,fontWeight: FontWeight.w600),

                      ],
                    ),
                  ),


                  const SizedBox(height: 24),


                  // --- Exercises Section ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios,
                            color: AppColors.kPrimaryColor, size: 28),
                        onPressed: () {
                          if (pageController.page! > 0) {
                            pageController.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                      ),
                      appText(
                        LangKeys.workoutExerciseBreakdown.tr,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.kTextColorPrimary,
                      ),
                      IconButton(
                        icon: const Icon(Icons.arrow_forward_ios,
                            color: AppColors.kPrimaryColor, size: 28),
                        onPressed: () {
                          if (pageController.page! < todayWorkouts.length - 1) {
                            pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                      )
                    ],
                  ),
                  const SizedBox(height: 16),

                  exercises.isNotEmpty
                      ? _buildExerciseGrid(exercises,todayWorkouts[index])
                      : Center(
                    child: Text(
                      "No exercises available",
                      style:
                      TextStyle(color: Colors.grey[600]),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }




  Widget _buildDifficultyIndicatorForLevel(String level) {
    int filledDots = 1;
    if (level.toLowerCase() == 'intermediate') {
      filledDots = 2;
    } else if (level.toLowerCase() == 'advanced') {
      filledDots = 3;
    }

    return Row(
      children: List.generate(3, (index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 2),
          width: 6,
          height: 6,
          decoration: BoxDecoration(
            color: index < filledDots ? Colors.white : Colors.white54,
            shape: BoxShape.circle,
          ),
        );
      }),
    );
  }

  Widget _buildExerciseGrid(List<Exercises>? exercises,TodayWorkouts todayWorkout) {
    if (exercises == null || exercises.isEmpty) {
      return Center(
        child: appText(
          "No exercises available",
            fontSize: 18,

            color: AppColors.black
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.8,
      ),
      itemCount: exercises.length,
      itemBuilder: (context, index) {
        final exercise = exercises[index];
        return GestureDetector(
          onTap: () => Get.toNamed(AppRoutes.workoutDetail,
            arguments: {
            "workout": todayWorkout,   // full workout object
            "exercise": exercise       // single exercise object
          },
          ),
            child: _RealExerciseCard(exercise: exercise));
      },
    );
  }
}

// --- Custom Helper Widgets ---

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoChip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white, size: 20),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(
            color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
      ],
    );
  }
}


// New widget for real exercise data
class _RealExerciseCard extends StatelessWidget {
  final Exercises exercise;

  const _RealExerciseCard({
    required this.exercise,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: (exercise.imageUrl != null && exercise.imageUrl!.isNotEmpty)
                    ? Image.network(
                  exercise.imageUrl!,
                  width: double.infinity,
                  height: 120,
                  fit: BoxFit.cover,
                  // Handle broken or blank images
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: double.infinity,
                      height: 120,
                      color: AppColors.kLightGreyColor,
                      child: Image.asset("assets/images/image_not_found.png",fit: BoxFit.cover,),
                    );
                  },
                )
                    : Container(
                  width: double.infinity,
                  height: 120,
                  color: AppColors.kLightGreyColor,
                  child: Image.asset("assets/images/image_not_found.png",fit: BoxFit.cover,),
                ),
              ),
              Positioned(
                bottom: -15,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: AppColors.kPrimaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                      Icons.play_arrow, color: Colors.white, size: 20),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(6.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                appText(
                  exercise.name.toString(),
                    fontWeight: FontWeight.bold,
                    color: AppColors.kTextColorPrimary,
                  fontSize: 16
                ),
                const SizedBox(height: 4),
                appText(
                  '${exercise.sets} sets × ${exercise.reps} reps',
                    color: AppColors.kTextColorSecondary, fontSize: 12
                ),
                exercise.durationSeconds==null?SizedBox():  appText(
                    exercise.durationSeconds.toString()+" Seconds",
                    fontWeight: FontWeight.bold,
                    color: AppColors.kTextColorPrimary,
                    fontSize: 16
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}




class SubscribeScreen extends StatelessWidget {
  const SubscribeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Illustration or Icon
              Icon(
                Icons.workspace_premium_rounded,
                size: 100,
                color: AppColors.iconColor,
              ),
              const SizedBox(height: 30),

              // Heading
              Text(
                "Subscribe to a Plan",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),

              // Subtitle
              Text(
                "Choose the plan that best fits your needs and unlock all features.",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.toNamed(AppRoutes.subscription,);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.backgroundColor,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Continue",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

}
