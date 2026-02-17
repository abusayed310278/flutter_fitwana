import 'dart:async';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/auth/controllers/onboardingStatusController.dart';
import 'package:fitwnata_app/features/dashboard/controller/main_screen_controller.dart';
import 'package:fitwnata_app/features/shop/services/cart_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart'; // Import GetX for navigation
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:fitwnata_app/features/auth/views/login_screen.dart';
import 'package:fitwnata_app/features/onboarding/views/onboarding_flow_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    print('SplashScreen: initState called');

    _decideNextScreen();
  }

  Future<void> _decideNextScreen() async {
    try {
      await Get.putAsync(() => CartService().init());


    } catch (e) {
      print('Error initializing CartService: $e');
    }
    print('SplashScreen: _decideNextScreen called');
    try {
      Map<String,dynamic> userData ={};
      // We wait for a short duration to ensure the branding is visible.
      await Future.delayed(const Duration(seconds: 2));

      print('SplashScreen: After delay');
      
      // CORRECT: Access the singleton instance via the static getter.
      final storage = StorageService.instance;
      print('SplashScreen: Got storage instance');
      
      // Check if there's an access token in shared preferences
      // This determines whether to go directly to dashboard or show login/onboarding
      final accessToken = storage.getAuthToken();
      final isGuest =  storage.getAsGuest();

     userData = storage.getUserData()??{};
      print('SplashScreen: accessToken = $accessToken');

      // Check if onboarding has been completed

      // This is a safety check. If the widget is no longer in the tree, we do not navigate.
      if (!mounted) {
        print('SplashScreen: Widget not mounted, returning');
        return;
      }

      print('SplashScreen: Navigating to next screen');
      // Based on whether we have an access token, navigate to the correct screen.
      if (accessToken != null && accessToken.isNotEmpty) {

        if(userData["role"].toString().toLowerCase().toString()=="customer"){


        await Get.find<OnboardingStatusController>().onboardingStatusAPI();

        print("wasoasdaksdjkashdhas${Get.find<OnboardingStatusController>().onboardingStatusModel.value.onboarding}");
        if(Get.find<OnboardingStatusController>().onboardingStatusModel.value.onboarding==false){
          Get.offAllNamed(AppRoutes.onboarding);

        }else{
          if(isGuest==true){
            Get.offAllNamed(AppRoutes.mainScreen,arguments: GuestModel(isGuest: true));

          }else{
            Get.offAllNamed(AppRoutes.mainScreen);
          }


        }
        }else{
          Get.offAllNamed(AppRoutes.trainerDashboard);
        }
        // Access token exists in shared preferences, go directly to dashboard
        print('SplashScreen: Access token found, navigating to dashboard');
      } else {
        // Onboarding not completed, show onboarding flow
        print('SplashScreen: Onboarding not completed, navigating to onboarding');
        Get.offAllNamed(AppRoutes.login);
      }
    } catch (e, stackTrace) {
      // If there's any error, navigate to onboarding as fallback
      print('Error in splash screen: $e');
      print('Stack trace: $stackTrace');
      if (mounted) {
        Get.offAllNamed(AppRoutes.login);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    print('SplashScreen: build called');
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Simplified image loading with error handling
            Image.asset(
              'assets/images/logo.png',
              width: 250,
              errorBuilder: (context, error, stackTrace) {
                // Fallback if image fails to load
                print('SplashScreen: Logo image failed to load: $error');
                return const Icon(Icons.fitness_center, size: 100, color: Colors.teal);
              },
            ),
            const SizedBox(height: 20),
            const CircularProgressIndicator(color: Colors.teal),
          ],
        ),
      ),
    );
  }
}