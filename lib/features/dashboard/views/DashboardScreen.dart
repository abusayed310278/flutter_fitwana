import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/dashboard/controller/main_screen_controller.dart';
import 'package:fitwnata_app/features/dashboard/controller/popular_workout_controller.dart';
import 'package:fitwnata_app/features/dashboard/widgets/popular_workout_detail_widget.dart';
import 'package:fitwnata_app/features/workout/models/today_workout_model.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../profile/controllers/profile_controller.dart';
import '../../workout/controllers/workout_controller.dart';
import '../../workout/views/workout_detail_screen.dart';
import '../views/main_screen.dart'; // Import MainScreenController
import 'dart:async';
import '../../profile/profile_screen.dart'; // Import ProfileScreen

// --- CONSTANTS ---
const Color kPrimaryColor = Color(0xFF0D5D5D);
const Color kBackgroundColor = Color(0xFFF7F8F8);
const Color kCardBackgroundColor = Colors.white;
const Color kTextColorPrimary = Color(0xFF1E232C);
const Color kTextColorSecondary = Color(0xFF838BA1);

// --- UPDATE: Converted to a StatefulWidget to work with GetX ---
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final ProfileController _profileController = Get.put(ProfileController());
  final PopularWorkoutController _popularWorkoutController = Get.put(PopularWorkoutController());

  // Don't initialize WorkoutController here to prevent automatic loading of workout data
  // final WorkoutController _workoutController = Get.put(WorkoutController());



  @override
  Widget build(BuildContext context) {
    // --- UPDATE: The Scaffold no longer has a bottomNavigationBar ---
    return Scaffold(
      backgroundColor: kBackgroundColor,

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

  // --- WIDGET BUILDERS (Helper methods remain part of the class) ---

  // Helper method to get greeting based on time of day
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
                    color: kTextColorSecondary,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  userName,
                  style: const TextStyle(
                    color: kTextColorPrimary,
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
                    setState(() {
                      // This will trigger a rebuild where we'll show the fallback
                    });
                  },
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: TextField(
        decoration: InputDecoration(
          hintText: LangKeys.search.tr.capitalize.toString(),
          hintStyle: const TextStyle(color: kTextColorSecondary),
          prefixIcon: const Icon(Icons.search, color: kTextColorSecondary),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: kPrimaryColor),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Text(
        title,
        style: const TextStyle(
          color: kTextColorPrimary,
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
            child: CircularProgressIndicator(color: kPrimaryColor),
          );
        }

        final workouts = _popularWorkoutController.popularWorkoutModel.value.popularWorkouts;

        if (workouts == null || workouts.isEmpty) {
          // Empty State
          return const Center(
            child: Text(
              'No popular workouts available today.',
              style: TextStyle(color: kTextColorSecondary, fontSize: 16),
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
                Get.to(()=>PopularWorkoutDetailScreen(),arguments: {
                "workout": workout,   // full workout object
                },);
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
          color: kCardBackgroundColor,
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
              color: kPrimaryColor,
            ),
            const SizedBox(height: 20),
             Text(
               LangKeys.yourPersonalizedPlan.tr.capitalize.toString(),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: kTextColorPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
             Text(
              LangKeys.navigateToTheWorkoutSectionToSeeYourPersonalizedPlan.tr.capitalize.toString(),
              style: TextStyle(
                fontSize: 16,
                color: kTextColorSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Check subscription status before navigating to workout screen
                  _checkSubscriptionAndNavigate();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child:  Text(
                  LangKeys.goToWorkouts.tr.capitalize.toString(),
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

  /// Check subscription status and navigate accordingly
  void _checkSubscriptionAndNavigate() async {
    // Show a loading indicator while checking subscription
    Get.dialog(
      const Center(
        child: CircularProgressIndicator(),
      ),
      barrierDismissible: false,
    );

    try {
      // Initialize workout controller to check subscription
      final workoutController = Get.put(WorkoutController());

      // Check subscription status
      await workoutController.checkSubscriptionStatus();

      // Close the loading dialog
      Get.back();

      // Navigate based on subscription status
      if (workoutController.hasActiveSubscription.value) {
        // User has active subscription, navigate to workout screen
        final mainScreenController = Get.find<MainScreenController>();
        mainScreenController.changeTabIndex(2); // Index 2 is the workout tab
      } else {
        // User doesn't have active subscription, navigate to subscription screen
        Get.toNamed(AppRoutes.subscription);
      }
    } catch (e) {
      // Close the loading dialog
      Get.back();

      // Show error and navigate to workout screen anyway
      Get.snackbar(
       LangKeys.error.tr.capitalize.toString(),
        'Failed to check subscription status: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      // Navigate to workout screen as fallback
      final mainScreenController = Get.find<MainScreenController>();
      mainScreenController.changeTabIndex(2); // Index 2 is the workout tab
    }
  }
}

// --- CUSTOM WIDGETS (These remain unchanged) ---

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
class _TodayPlanCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;
  final String level;
  final double progress; // 0.0 to 1.0
  final VoidCallback onTap;

  const _TodayPlanCard({
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.level,
    required this.progress,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: kCardBackgroundColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(imagePath, width: 80, height: 80, fit: BoxFit.cover),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: kTextColorPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(fontSize: 14, color: kTextColorSecondary),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: LinearProgressIndicator(
                                value: progress,
                                minHeight: 12,
                                backgroundColor: kBackgroundColor,
                                valueColor: const AlwaysStoppedAnimation<Color>(kPrimaryColor),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${(progress * 100).toInt()}%',
                            style: const TextStyle(
                              color: kPrimaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              top: -26,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: kTextColorPrimary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  level,
                  style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// New widget for today's plan card that uses real workout data
class _TodaysPlanCard extends StatelessWidget {
  final Workout workout;
  final double progress; // 0.0 to 1.0
  final VoidCallback onTap;

  const _TodaysPlanCard({
    required this.workout,
    required this.progress,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: kCardBackgroundColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Row(
              children: [
                // Workout thumbnail
                // ClipRRect(
                //   borderRadius: BorderRadius.circular(12),
                //   child: workout.thumbnailUrl != null
                //       ? Image.network(
                //           workout.thumbnailUrl!,
                //           width: 80,
                //           height: 80,
                //           fit: BoxFit.cover,
                //           errorBuilder: (context, error, stackTrace) {
                //             return Container(
                //               width: 80,
                //               height: 80,
                //               color: kPrimaryColor.withOpacity(0.1),
                //               child: const Icon(Icons.fitness_center, size: 40, color: kPrimaryColor),
                //             );
                //           },
                //         )
                //       : Container(
                //           width: 80,
                //           height: 80,
                //           color: kPrimaryColor.withOpacity(0.1),
                //           child: const Icon(Icons.fitness_center, size: 40, color: kPrimaryColor),
                //         ),
                // ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        workout.title.toString(),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: kTextColorPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${workout.duration} min • ${workout.caloriesBurned} cal',
                        style: const TextStyle(fontSize: 14, color: kTextColorSecondary),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: LinearProgressIndicator(
                                value: progress,
                                minHeight: 12,
                                backgroundColor: kBackgroundColor,
                                valueColor: const AlwaysStoppedAnimation<Color>(kPrimaryColor),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${(progress * 100).toInt()}%',
                            style: const TextStyle(
                              color: kPrimaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              top: -26,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: _getLevelColor(workout.level.toString()),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  workout.level.toString(),
                  style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Get color based on workout level
  Color _getLevelColor(String level) {
    switch (level.toLowerCase()) {
      case 'beginner':
        return Colors.green;
      case 'intermediate':
        return Colors.orange;
      case 'advanced':
        return Colors.red;
      default:
        return kTextColorPrimary;
    }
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