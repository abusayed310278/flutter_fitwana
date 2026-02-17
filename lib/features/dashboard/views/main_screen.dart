// main_screen.dart

import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/feature_coming_soon_widget.dart';
import 'package:fitwnata_app/features/booking/views/calendar_screen.dart';
import 'package:fitwnata_app/features/dashboard/controller/main_screen_controller.dart';
import 'package:fitwnata_app/features/dashboard/controller/popular_workout_controller.dart';
import 'package:fitwnata_app/features/dashboard/views/DashboardScreen.dart';
import 'package:fitwnata_app/features/guestMode_view/guest_calender_view.dart';
import 'package:fitwnata_app/features/guestMode_view/guest_dashboard_view.dart';
import 'package:fitwnata_app/features/guestMode_view/guest_profile_view.dart';
import 'package:fitwnata_app/features/guestMode_view/guest_workout_view.dart';
import 'package:fitwnata_app/features/profile/controllers/profile_controller.dart';
import 'package:fitwnata_app/features/profile/profile_screen.dart';
import 'package:fitwnata_app/features/workout/controllers/workout_controller.dart';
import 'package:fitwnata_app/features/workout/views/workout_screen.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../shop/views/shop_screen.dart';
import '../../shop/controllers/shop_controller.dart'; // Import shop controller




/// MainScreen is now a StatelessWidget because its state is managed by GetX.
class MainScreen extends GetView<MainScreenController> {
   MainScreen({Key? key}) : super(key: key);


  // List of the pages for each tab
  static final List<Widget> _pages = <Widget>[
    const DashboardScreen(), // Placeholder
    // const ComingSoonScreen(),
    const CalendarScreen(),
    // const ComingSoonScreen(),
    const WorkoutScreen(),
    // const ComingSoonScreen(),
    const ShopScreen(false),      // Placeholder
    // const ComingSoonScreen(),

    ProfileScreen(),   // Our localized Profile Screen
    // const ComingSoonScreen(),

  ];  static final List<Widget> _guestPages = <Widget>[
    GuestDashboardScreen(isGuest: true,), // Placeholder
    // const ComingSoonScreen(),
    const GuestCalendarScreen(),
    // const ComingSoonScreen(),
    const GuestWorkoutScreen(),
    // const ComingSoonScreen(),
    const ShopScreen(true),      // Placeholder
    // const ComingSoonScreen(),

     GuestProfileScreen(isGuest: true,),   // Our localized Profile Screen
    // const ComingSoonScreen(),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Obx widget rebuilds its child whenever a reactive variable inside it changes.
      // CHANGED from IndexedStack to only load the current page
      body: Obx(() => IndexedStack(
        index: controller.selectedIndex.value,
        children: controller.isGuestMode.value.isGuest==true?_guestPages:_pages,
      )),
      bottomNavigationBar: Obx(() => _buildBottomNavigationBar(controller)),
    );
  }

  // The Bottom Navigation Bar now takes the controller as an argument.
  Widget _buildBottomNavigationBar(MainScreenController controller) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: BottomNavigationBar(
        // The labels are now translated using .tr from GetX
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: const Icon(Icons.home_filled), label: LangKeys.navHome.tr),
          BottomNavigationBarItem(icon: const Icon(Icons.calendar_today), label: LangKeys.navCalendar.tr),
          BottomNavigationBarItem(icon: const Icon(Icons.fitness_center), label: LangKeys.navWorkout.tr),
          BottomNavigationBarItem(
            icon: Stack(
              children: [
                const Icon(Icons.shopping_bag_outlined),
                Obx(() {
                  // Get the shop controller to access cart information
                  // Handle the case where ShopController might not be available yet
                  try {
                    final shopController = Get.find<ShopController>();
                    final cartItemCount = shopController.cartService.cart.value.totalItems;
                    if (cartItemCount > 0) {
                      return Positioned(
                        right: -2,
                        top: -2,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: AppColors.kPrimaryColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 18,
                            minHeight: 18,
                          ),
                          child: Text(
                            '$cartItemCount',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      );
                    }
                  } catch (e) {
                    // ShopController not found, return empty widget
                    print('ShopController not found: $e');
                  }
                  return const SizedBox.shrink();
                }),
              ],
            ), 
            label: LangKeys.navShop.tr
          ),
          BottomNavigationBarItem(icon: const Icon(Icons.person), label: LangKeys.navProfile.tr),
        ],
        // The currentIndex and onTap now read from and write to the controller.
        currentIndex: controller.selectedIndex.value,
        onTap: (index) {
          controller.changeTabIndex(index);

          // 🔄 When Shop tab is selected, refresh data
          if (index == 0) {
            try {
            Get.find<ProfileController>().loadProfile();
            Get.find<PopularWorkoutController>().fetchPopularWorkout();
            } catch (e) {
              debugPrint("ShopController refresh failed: $e");
            }
          }
          if (index == 2) {
            try {
            Get.find<WorkoutController>().initialize();
            } catch (e) {
              debugPrint("ShopController refresh failed: $e");
            }
          }
          if (index == 3) {
            try {
              final shopController = Get.find<ShopController>();
              shopController.loadProducts(); // or your refresh method
              shopController.loadCategories(); // or your refresh method
            } catch (e) {
              debugPrint("ShopController refresh failed: $e");
            }
          }
        },        backgroundColor: Colors.transparent,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor:  AppColors.kPrimaryColor,
        unselectedItemColor:  AppColors.kTextColorSecondary,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
        showUnselectedLabels: true,
      ),
    );
  }
}