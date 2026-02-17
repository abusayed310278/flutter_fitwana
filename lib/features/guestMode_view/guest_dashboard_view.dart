import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/dashboard/controller/main_screen_controller.dart';
import 'package:fitwnata_app/features/dashboard/controller/popular_workout_controller.dart';
import 'package:fitwnata_app/features/dashboard/widgets/popular_workout_detail_widget.dart';
import 'package:fitwnata_app/features/profile/controllers/profile_controller.dart';
import 'package:fitwnata_app/features/workout/models/today_workout_model.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';

class GuestDashboardScreen extends StatelessWidget {
  final bool isGuest;

   GuestDashboardScreen({
    super.key,
    required this.isGuest,
  });
  final ProfileController _profileController = Get.put(ProfileController());
  final PopularWorkoutController _popularWorkoutController = Get.put(PopularWorkoutController());
  // ----------------------------
  // Login Required Popup
  // ----------------------------
  void showLoginRequiredDialog() {
    Get.defaultDialog(
      title: "Login Required",
      middleText: "Please login to access this feature.",
      confirm: ElevatedButton(
        onPressed: () {
          Get.back();
          Get.toNamed(AppRoutes.login); // <-- Replace with your login route
        },
        child: const Text("Continue to Login"),
      ),
      cancel: TextButton(
        onPressed: () => Get.back(),
        child: const Text("Cancel"),
      ),
    );
  }

  // ----------------------------
  // Wrapper for any tap event
  // ----------------------------
  void handleTap(Function action) {
    if (isGuest) {
      showLoginRequiredDialog();
    } else {
      action();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // YOUR UI STAYS EXACTLY THE SAME
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () {
            _profileController.loadProfile();
            return _popularWorkoutController.fetchPopularWorkout();
          },
          child: SingleChildScrollView(
            // Added a bottom padding to ensure content isn't hidden by the nav bar
            padding: const EdgeInsets.fromLTRB(0, 20, 0, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                // const SizedBox(height: 24),
                // _buildSearchBar(),
                const SizedBox(height: 24),
                _buildSectionTitle('Popular Workouts'),
                const SizedBox(height: 16),
                _buildPopularWorkoutsList(),
                const SizedBox(height: 24),
                _buildSectionTitle('Today Plan'),
                const SizedBox(height: 16),
                _buildTodayPlanList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Obx(() {
            if (_profileController.isLoading.value) {
              return const CircularProgressIndicator();
            }

            final userName = _profileController.user.value?.name ?? 'User';

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _getGreeting(),
                  style: const TextStyle(
                    color: AppColors.kTextColorSecondary,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  userName,
                  style: const TextStyle(
                    color: AppColors.kTextColorPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            );
          }),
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
                // Get.to(() =>  ProfileScreen());
              },
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.kPrimaryColor.withOpacity(0.3),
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
  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return '${LangKeys.goodMorning.tr.capitalize.toString()} 🔥';
    } else if (hour < 17) {
      return '${LangKeys.goodAfternoon.tr.capitalize.toString()} 🌤️';
    } else if (hour < 20) {
      return '${LangKeys.goodEvening.tr.capitalize.toString()}g 🌆';
    } else {
      return '${LangKeys.goodEvening.tr.capitalize.toString()} 😴';
    }
  }
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.kTextColorPrimary,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
  Widget _buildPopularWorkoutsList() {
    return SizedBox(
      height: 200,
      child: Obx(() {
        if (_popularWorkoutController.popularWorkoutLoader.value) {
          // Loader
          return const Center(
            child: CircularProgressIndicator(color: AppColors.kPrimaryColor),
          );
        }

        final workouts = _popularWorkoutController.popularWorkoutModel.value.popularWorkouts;

        if (workouts == null || workouts.isEmpty) {
          // Empty State
          return const Center(
            child: Text(
              'No popular workouts available today.',
              style: TextStyle(color: AppColors.kTextColorSecondary, fontSize: 16),
            ),
          );
        }

        // Data Loaded
        return ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.only(left: 24.0, right: 12),
          itemCount: workouts.length,
          separatorBuilder: (_, __) => const SizedBox(width: 16),
          itemBuilder: (context, index) {
            final workout = workouts[index];
            return _PopularWorkoutCard(
              imagePath: workout.imageUrl ?? "",
              title: workout.title ?? "Unknown Workout",
              kcal: workout.caloriesBurned ?? "0",
              time: workout.duration ?? "0",
              onTap: () {
                // Navigate to detail screen or play workout
                showLoginRequiredDialog();
                // Get.to(()=>PopularWorkoutDetailScreen(),arguments: {
                //   "workout": workout,   // full workout object
                // },);
              },
            );
          },
        );
      }),
    );
  }

  Widget _buildTodayPlanList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.fitness_center,
              size: 60,
              color: AppColors.kPrimaryColor,
            ),
            const SizedBox(height: 20),
            Text(
              LangKeys.yourPersonalizedPlan.tr.capitalize.toString(),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.kTextColorPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              "To View Your Personalized Plan, Please Login to Continue",
              // LangKeys.navigateToTheWorkoutSectionToSeeYourPersonalizedPlan.tr.capitalize.toString(),
              style: TextStyle(
                fontSize: 16,
                color:AppColors. kTextColorSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Check subscription status before navigating to workout screen
                  // _checkSubscriptionAndNavigate();
                  showLoginRequiredDialog();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.kPrimaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child:  Text(
                  "Continue Login",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


}
class _PopularWorkoutCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String kcal;
  final String time;
  final VoidCallback onTap;

  const _PopularWorkoutCard({
    required this.imagePath,
    required this.title,
    required this.kcal,
    required this.time,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: screenWidth * 0.7,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              // Background Image with error handling
              (imagePath.isNotEmpty)
                  ? Image.network(
                imagePath,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    "assets/images/image_not_found.png", // fallback asset
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  );
                },
              )
                  : Image.asset(
                "assets/images/image_not_found.png", // placeholder if empty
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),

              // Gradient overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.black.withOpacity(0.7), Colors.transparent],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
              ),

              // Text and chips
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _InfoChip(
                      icon: Icons.local_fire_department,
                      text: "$kcal kcal",
                    ),
                    const SizedBox(height: 10),
                    _InfoChip(
                      icon: Icons.timer_outlined,
                      text: "$time min",
                    ),
                  ],
                ),
              ),

              // Play button aligned
              // Positioned(
              //   top: 70,
              //   right: 16,
              //   child: CircleAvatar(
              //     backgroundColor: kPrimaryColor.withOpacity(0.8),
              //     radius: 25,
              //     child: const Icon(Icons.play_arrow, color: Colors.white, size: 28),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );

  }
}
class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoChip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.8),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 16),
          const SizedBox(width: 6),
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }
}