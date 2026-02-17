import 'package:fitwnata_app/features/profile/controllers/profile_controller.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_app_button.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';

class GuestWorkoutScreen extends StatelessWidget {
  final bool isGuest;

  const GuestWorkoutScreen({super.key, this.isGuest = true});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 20),

            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.lock,
                          color: AppColors.kPrimaryColor, size: 80),

                      const SizedBox(height: 20),

                      appText(
                        "Unlock your personalized workouts",
                        color: AppColors.black,
                        fontSize: 22,
                        maxLines: 2,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 12),

                      appText(
                        "Login to access today’s workout plan, track progress, and enjoy full app features!",
                        color: AppColors.kTextColorSecondary,
                        fontSize: 16,
                        maxLines: 5,

                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 40),

                      appButton(
                        
                        "Continue Login",
                          txtColor: AppColors.white,
                        padding: EdgeInsets.all(12),
                        fontSize: 18,
                        onTap: () {
                          Get.toNamed(AppRoutes.login);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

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
}
