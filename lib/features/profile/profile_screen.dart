// profile_screen.dart

import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/booking/views/appointment_history_screen.dart';
import 'package:fitwnata_app/features/nutrition/views/meal_plan_screen.dart';
import 'package:fitwnata_app/features/shop/controllers/shop_controller.dart';
import 'package:fitwnata_app/features/shop/models/cart_model.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:fitwnata_app/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../localization/app_translations.dart';
import 'package:fitwnata_app/features/auth/views/login_screen.dart';
import 'package:fitwnata_app/features/onboarding/controllers/onboarding_api_controller.dart';

import 'views/subscription_plan_screen.dart';

// import '../../booking/views/appointment_list_screen.dart';
import 'views/edit_profile_screen.dart';
import 'views/payment_methods_screen.dart';

// import '../../onboarding/controllers/onboarding_api_controller.dart';
import 'controllers/profile_controller.dart';
import 'models/profile_model.dart';
import 'package:fitwnata_app/features/nutrition/views/weekly_meal_plan_screen.dart';

// --- CONSTANTS for easy styling ---
const Color kPrimaryColor = Color(0xFF1B7B7B);
const Color kLightTealColor = Color(0xFFE0F2F2);
const Color kTextColorPrimary = Color(0xFF1E232C);
const Color kTextColorSecondary = Color(0xFF838BA1);
const Color kScreenBackground = Color(0xFFF7F8F8);

class ProfileScreen extends StatelessWidget {
  ProfileScreen({Key? key}) : super(key: key);

  // Helper map to get the display name from language code
  final Map<String, String> languageMap = const {
    'en': 'English',
    'ar': 'العربية',
    'fr': 'Français',
  };
  final ProfileController _profileController = Get.find();

  // Save the selected language and update the app's locale using GetX
  Future<void> _updateLanguage(String languageCode, String countryCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language_code', languageCode);
    await prefs.setString('country_code', countryCode);

    // Update GetX locale
    Get.updateLocale(Locale(languageCode, countryCode));

    // Optional: show a translated snackbar
    Get.snackbar(
      languageMap[languageCode] ?? 'Language Changed',
      'language_changed_message'.tr,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: kPrimaryColor,
      colorText: Colors.white,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScreenBackground,

      body: Stack(
        children: [
          SingleChildScrollView(
            child: Obx(() {
              return Column(
                children: [

                  _buildProfileHeader(context),
                  _buildSettingsList(context),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    if (_profileController.user.value == null ||
        _profileController.profile.value == null) {
      return SizedBox(
          height: Get.height/100*30,
          child: Center(child: CircularProgressIndicator()));
    }
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2E9A9A), Color(0xFF1B7B7B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 30,),
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: const Icon(Icons.edit_outlined, color: Colors.white),
                onPressed: () {
                  Get.to(() => const EditProfileScreen());
                },
              ),
            ),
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
            const SizedBox(height: 10),
            Obx(() {
              final user = _profileController.user.value;
              if (user != null) {
                return Text(
                  user.name!.capitalize.toString(),
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                );
              }
              return const Text(
                'User',
                style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              );
            }),
            const SizedBox(height: 4),
            Obx(() {
              final user = _profileController.user.value;
              final profile = _profileController.profile.value;

              String ageText = '';
              String genderText = '';
              String heightText = '';

              // Get age from user or profile
              if (profile!.dateOfBirth != null) {
                ageText = '${DateTime
                    .now()
                    .year - DateTime
                    .parse(profile.dateOfBirth!)
                    .year} years';
              } else if (profile.dateOfBirth != null) {
                ageText = '${DateTime
                    .now()
                    .year - DateTime
                    .parse(profile.dateOfBirth!)
                    .year} years';
              }

              // Get gender from user or profile
              if (profile!.gender != null) {
                genderText = profile!
                    .gender
                    .toString()
                    .capitalize
                    .toString();
              } else if (profile!.gender != null) {
                genderText = profile!.gender!.toString().capitalize.toString();
              }

              // Get height from user or profile
              if (profile!.heightCm != null) {
                heightText = '${profile!.heightCm!} cm';
              } else if (profile?.heightCm != null) {
                heightText = '${profile!.heightCm!.toInt()} cm';
              }

              // Build display text
              List<String> infoParts = [];
              if (ageText.isNotEmpty) infoParts.add(ageText);
              if (genderText.isNotEmpty) infoParts.add(genderText);
              // if (heightText.isNotEmpty) infoParts.add(heightText);

              final infoText = infoParts.join(' • ');

              return Text(
                infoText,
                style: const TextStyle(fontSize: 16, color: Colors.white70),
              );
            }),
            // const Spacer(flex: 2),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsList(BuildContext context) {
    String currentLangCode = Get.locale?.languageCode ?? 'en';
    if (_profileController.user.value == null ||
        _profileController.profile.value == null) {
      return SizedBox(
          height: Get.height/100*30,
          child: Center(child: CircularProgressIndicator()));
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Obx(() {
              final user = _profileController.user.value;
              final profile = _profileController.profile.value;

              // Get weight from user or profile
              String weightText = 'N/A';
              if (profile!.weightKg != null) {
                weightText = '${profile!.weightKg!.toStringAsFixed(0)}kg';
              } else if (profile?.weightKg != null) {
                weightText = '${profile!.weightKg!.toInt()}kg';
              }

              // Get height from user or profile
              String heightText = 'N/A';
              if (profile!.heightCm != null) {
                heightText = '${profile!.heightCm!.toStringAsFixed(0)}cm';
              } else if (profile?.heightCm != null) {
                heightText = '${profile!.heightCm!.toInt()}cm';
              }

              // Calculate active time based on user creation date
              String activeText = 'N/A';
              if (user?.createdAt != null) {
                final now = DateTime.now();
                final created = profile!.createdAt!;
                final difference = now.difference(created);
                final days = difference.inDays;

                if (days < 1) {
                  activeText = 'Just joined';
                } else if (days == 1) {
                  activeText = '1 day';
                } else if (days < 7) {
                  activeText = '$days days';
                } else if (days < 30) {
                  final weeks = (days / 7).floor();
                  activeText = '$weeks week${weeks > 1 ? "s" : ""}';
                } else if (days < 365) {
                  final months = (days / 30).floor();
                  activeText = '$months month${months > 1 ? "s" : ""}';
                } else {
                  final years = (days / 365).floor();
                  activeText = '$years year${years > 1 ? "s" : ""}';
                }
              } else if (profile?.createdAt != null) {
                final now = DateTime.now();
                final created = profile!.createdAt!;
                final difference = now.difference(created);
                final days = difference.inDays;

                if (days < 1) {
                  activeText = 'Just joined';
                } else if (days == 1) {
                  activeText = '1 day';
                } else if (days < 7) {
                  activeText = '$days days';
                } else if (days < 30) {
                  final weeks = (days / 7).floor();
                  activeText = '$weeks week${weeks > 1 ? "s" : ""}';
                } else if (days < 365) {
                  final months = (days / 30).floor();
                  activeText = '$months month${months > 1 ? "s" : ""}';
                } else {
                  final years = (days / 365).floor();
                  activeText = '$years year${years > 1 ? "s" : ""}';
                }
              }

              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _StatItem(label: LangKeys.weight.tr, value: weightText),
                  _StatItem(label: LangKeys.height.tr, value: heightText),
                  _StatItem(label: LangKeys.active.tr, value: activeText),
                ],
              );
            }),
          ),
          const SizedBox(height: 20),
          Text(
            LangKeys.settingDetails.tr, // Using .tr for translation
            style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kTextColorPrimary),
          ),
          const SizedBox(height: 15),
          _SettingsListItem(
            icon: Icons.language_outlined,
            title: LangKeys.language.tr,
            trailingText: languageMap[currentLangCode],
            onTap: () => _showLanguageDialog(context),
          ),
          _SettingsListItem(
              icon: Icons.workspace_premium_rounded,
              title: LangKeys.mySubscriptions.tr,
              onTap: () {
                Get.toNamed(AppRoutes.subscription);
              }),
          _SettingsListItem(
              icon: Icons.list_alt,
              title: LangKeys.myOrders.tr,
              onTap: () {
                Get.toNamed(AppRoutes.orderScreen);
              }),
          // _SettingsListItem(
          //     icon: Icons.apple,
          //     title: LangKeys.nutritionPlans.tr,
          //     onTap: () {
          //       // Navigate to nutrition plans screen
          //       Get.to(() => const NutritionPlanScreen());
          //     }),
          _SettingsListItem(
              icon: Icons.calendar_today,
              title: "Meal Plan",
              onTap: () {
                // Navigate to weekly meal plan screen
                Get.to(() => MealPlanScreen());
              }),
          _SettingsListItem(
              icon: Icons.calendar_today_outlined,
              title: LangKeys.appointments.tr.capitalize.toString(),
              onTap: () {
                Get.to(() => const AppointmentHistoryScreen());
              }),
          _SettingsListItem(
              icon: Icons.credit_card_outlined,
              title: LangKeys.paymentMethods.tr,
              onTap: () {
                Get.to(() => const PaymentMethodsScreen());
              }),
          // _SettingsListItem(
          //     icon: Icons.notifications_outlined,
          //     title: LangKeys.notificationSettings.tr,
          //     onTap: () {}),
          // _SettingsListItem(
          //     icon: Icons.shield_outlined,
          //     title: LangKeys.privacySettings.tr,
          //     onTap: () {}),
          _SettingsListItem(
            icon: Icons.delete,
            title: LangKeys.delete.tr,
            onTap: () => _showDeleteDialog(context),
            iconColor: Colors.red,
            textColor: Colors.red,
            iconContainerColor: Colors.red.withOpacity(0.1),
          ),
          _SettingsListItem(
            icon: Icons.logout,
            title: LangKeys.logout.tr,
            onTap: () => _showLogoutDialog(context),
            iconColor: Colors.red,
            textColor: Colors.red,
            iconContainerColor: Colors.red.withOpacity(0.1),
          ),
        ],
      ),
    );
  }

  // --- MODIFIED METHOD ---
  // This method now uses AlertDialog and ListTile to gain full control over the
  // dialog's behavior, ensuring the checkmark update is visible before closing.
  void _showLanguageDialog(BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: Text(LangKeys.selectLanguage.tr),
        // Use a custom widget for content to avoid default padding and manage state
        contentPadding: const EdgeInsets.symmetric(vertical: 12.0),
        content: StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            String selectedLangCode = Get.locale?.languageCode ?? 'en';

            // Helper function to create each language option using ListTile
            Widget buildOption(String title, String langCode,
                String countryCode) {
              bool isSelected = selectedLangCode == langCode;
              return ListTile(
                title: Text(
                  title,
                  style: TextStyle(
                    fontWeight: isSelected ? FontWeight.bold : FontWeight
                        .normal,
                    color: isSelected ? kPrimaryColor : kTextColorPrimary,
                  ),
                ),
                trailing: isSelected
                    ? const Icon(Icons.check, color: kPrimaryColor)
                    : null,
                onTap: () async {
                  // 1. Update the UI to show the new selection immediately
                  setState(() {
                    selectedLangCode = langCode;
                  });

                  // 2. Update the app's language
                  await _updateLanguage(langCode, countryCode);
                  print('isDialogOpen ');
                  print(Get.isDialogOpen);
                  Get.back(result: true);
                  // 3. Wait a moment to show the visual feedback, then close the dialog
                  Future.delayed(const Duration(milliseconds: 300), () {
                    Get.back();
                    if (Get.isDialogOpen ?? false) {
                      Get.back(); // Close the dialog
                    }
                  });
                },
              );
            }

            // Use a Column inside a SizedBox to constrain the height
            return SizedBox(
              width: double.maxFinite,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                // Important to make column wrap content
                children: <Widget>[
                  buildOption('English', 'en', 'US'),
                  buildOption('العربية (Arabic)', 'ar', 'SA'),
                  buildOption('Français (French)', 'fr', 'FR'),
                ],
              ),
            );
          },
        ),
      ),
      barrierDismissible: true, // Allow user to tap outside to close
    );
  }

  void _showLogoutDialog(BuildContext context) {
    Get.defaultDialog(
      title: LangKeys.logoutConfirmTitle.tr,
      middleText: LangKeys.logoutConfirmContent.tr,
      textCancel: LangKeys.cancel.tr,
      textConfirm: LangKeys.logout.tr,
      confirmTextColor: Colors.white,
      onConfirm: () {
        print('Logging out...');
        StorageService.instance.clearAuthData();
        Get
            .find<ShopController>()
            .cartService
            .cart
            .value = Cart(
            items: [], createdAt: DateTime.now(), updatedAt: DateTime.now());
        Get.offAll(() => LoginScreen()); // Navigate and clear all previous routes
      },
    );
  }
  void _showDeleteDialog(BuildContext context) {
    Get.defaultDialog(
      title: LangKeys.delete.tr,
      middleText: LangKeys.areYouSureYouWantToDeleteAccount.tr,
      textCancel: LangKeys.cancel.tr,
      textConfirm: LangKeys.confirm.tr,
      confirmTextColor: Colors.white,
      onConfirm: () {
        print('Logging out...');
        Get
            .find<ShopController>()
            .cartService
            .cart
            .value = Cart(
            items: [], createdAt: DateTime.now(), updatedAt: DateTime.now());
        Get.offAll(() =>
            LoginScreen()); // Navigate and clear all previous routes
      },
    );
  }
}

// --- Reusable custom widgets (No changes needed here) ---

class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label,
            style: const TextStyle(fontSize: 14, color: kTextColorSecondary)),
        const SizedBox(height: 4),
        Text(value,
            style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kTextColorPrimary)),
      ],
    );
  }
}

class _SettingsListItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final String? trailingText;
  final Color? iconColor;
  final Color? textColor;
  final Color? iconContainerColor;

  const _SettingsListItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.trailingText,
    this.iconColor,
    this.textColor,
    this.iconContainerColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: iconContainerColor ?? kLightTealColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor ?? kPrimaryColor, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: textColor ?? kTextColorPrimary),
              ),
            ),
            if (trailingText != null)
              Text(
                trailingText!,
                style: const TextStyle(
                  fontSize: 14,
                  color: kTextColorSecondary,
                ),
              ),
            const SizedBox(width: 8),
            if (title != LangKeys.logout.tr)
              Icon(Icons.chevron_right,
                  color: kTextColorSecondary.withOpacity(0.7)),
          ],
        ),
      ),
    );
  }
}