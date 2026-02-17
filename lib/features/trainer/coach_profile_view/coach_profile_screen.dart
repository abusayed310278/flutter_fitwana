import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_app_button.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/features/auth/views/login_screen.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fitwnata_app/features/trainer/coach_profile_view/controller/coach_profile_controller.dart';

class CoachProfileScreen extends GetView<CoachProfileController> {
  const CoachProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        elevation: 0,
        centerTitle: true,
        leading: BackButton(color: AppColors.white,),
        title: const Text(
          "Coach Profile",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: Obx(() {
        final model = controller.coachInformationModel.value;

        if (model == null || model.data == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final data = model.data!;

        return SingleChildScrollView(
          child: Column(
            children: [
              // Gradient Header
              Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 180,
                    decoration:  BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppColors.backgroundColor, AppColors.backgroundColor],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                  ),

                  // Profile Avatar
                  Positioned(
                    bottom: -60,
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: 55,
                        backgroundImage:
                        NetworkImage(data.profilePhotoUrl ?? ''),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 80),

              // Display Name
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(children: [
                  appText(
                      data.displayName ?? "${data.name ?? ''} ${data.lastName ?? ''}",
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      textAlign: TextAlign.center,
                      maxLines: 3
                  ),
                  const SizedBox(height: 6),

                  // Email
                  appText(
                      data.email ?? '',
                      color: Colors.grey, fontSize: 18,
                  maxLines: 2),
                  const SizedBox(height: 16),

                  // Bio
                  if (data.bio != null && data.bio!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: appText(
                        data.bio!,
                        textAlign: TextAlign.center,
                          fontSize: 16, color: Colors.black87,
                        maxLines: 10
                      ),
                    ),
                ],),
              ),


              const SizedBox(height: 10),

              // Info Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Card(
                  elevation: 3,
                  color: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        _buildInfoTile(Icons.phone_android, "WhatsApp", data.whatsapp),
                        // const Divider(),
                        // _buildInfoTile(Icons.verified, "Status", data.status),
                        const Divider(),
                        _buildInfoTile(Icons.check_circle_outline, "Active",
                            data.isActive == "1" ? "Yes" : "No"),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              appButton(LangKeys.logout.tr.capitalize.toString(),onTap: () => _showLogoutDialog(context),
              btnColor: AppColors.buttonColor,
                margin: EdgeInsets.symmetric(horizontal: 20),
                txtColor: AppColors.white,
                fontSize: 18,
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildInfoTile(IconData icon, String title, String? value) {
    return Row(
      children: [
        Icon(icon, color: AppColors.iconColor, size: 22),
        const SizedBox(width: 10),
        Expanded(
          child: appText(
            title,
              fontWeight: FontWeight.w600, fontSize: 16
          ),
        ),
        appText(
          value ==null?"N/A": value.toString().capitalize.toString(),
          maxLines: 2,
          fontSize: 15,

          color: Colors.black87,
        ),
      ],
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
        StorageService.instance.clearAll();
        Get.offAll(() => LoginScreen()); // Navigate and clear all previous routes
      },
    );
  }


}
