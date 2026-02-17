import 'package:fitwnata_app/features/profile/controllers/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';

const Color kPrimaryColor = Color(0xFF1B7B7B);
const Color kLightTealColor = Color(0xFFE0F2F2);
const Color kTextColorPrimary = Color(0xFF1E232C);
const Color kTextColorSecondary = Color(0xFF838BA1);
const Color kScreenBackground = Color(0xFFF7F8F8);

class GuestProfileScreen extends StatelessWidget {
  final bool isGuest;

   GuestProfileScreen({
    Key? key,
    required this.isGuest,
  }) : super(key: key);
  final ProfileController _profileController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScreenBackground,
      body: Column(
        children: [
          _buildGuestHeader(),
          const SizedBox(height: 20),
          _buildGuestMessage(),
          const Spacer(),
          _buildContinueLoginButton(),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildGuestHeader() {
    return Container(
      width: double.infinity,
      height: Get.height * 0.32,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2E9A9A), Color(0xFF1B7B7B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Obx(() {
            // Use avatar from profile controller
            final avatarUrl = _profileController.avatarUrl.value;
            if (avatarUrl.isNotEmpty) {
              return CircleAvatar(
                radius: 45,
                backgroundImage: NetworkImage(avatarUrl),
                onBackgroundImageError: (exception, stackTrace) {
                  // Handle network image error
                },
              );
            } else {
              return const CircleAvatar(
                radius: 45,
                backgroundImage: AssetImage(
                    'assets/images/profile.jpg'),
              );
            }
          }),

          const SizedBox(height: 12),
          Text(
            "Guest User",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "Explore Fitwnata",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 15,
            ),
          )
        ],
      ),
    );
  }

  Widget _buildGuestMessage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(Icons.lock_outline, size: 35, color: kPrimaryColor),
            const SizedBox(height: 12),
            Text(
              "You're browsing in Guest Mode",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: kTextColorPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Login to unlock your personalized fitness profile, track progress, meal plans and more.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: kTextColorSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContinueLoginButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: ElevatedButton(
        onPressed: () {
          Get.toNamed(AppRoutes.login);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: kPrimaryColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
          minimumSize: Size(double.infinity, 52),
        ),
        child: Text(
          "Continue Login",
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
