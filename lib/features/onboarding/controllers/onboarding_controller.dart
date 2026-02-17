import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/onboarding_data_model.dart';

class OnboardingController extends GetxController {
  final PageController pageController = PageController();

  // Make the entire data model reactive.
  final data = OnboardingDataModel().obs;

  // Make the current page index reactive.
  final currentPage = 0.obs;

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void onPageChanged(int page) {
    currentPage.value = page;
  }

  void nextPage() {
    if (currentPage.value < 5) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }

  void previousPage() {
    if (currentPage.value > 0) {
      pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }

  // --- Methods to update the model ---
  void setUsername(String name) {
    data.value.username = name;
    // No need to call update() or refresh() for simple types
  }

  void setGender(Gender gender) {
    data.value.gender = gender;
    data.refresh(); // Refresh the reactive object to update the UI
  }

  void toggleWorkout(String workout) {
    if (data.value.preferredWorkouts.contains(workout)) {
      data.value.preferredWorkouts.remove(workout);
    } else {
      data.value.preferredWorkouts.add(workout);
    }
    data.refresh();
  }

  void setHealthCondition(String condition) {
    data.value.healthConditions = [condition];
    data.refresh();
  }

  void setTrainingLocation(TrainingLocation location) {
    data.value.trainingLocation = location;
    data.refresh();
  }

  void setTrainingLevel(TrainingLevel level) {
    data.value.trainingLevel = level;
    data.refresh();
  }

  void setNutritionKnowledge(NutritionKnowledge knowledge) {
    data.value.nutritionKnowledge = knowledge;
    data.refresh();
  }

  void finishOnboarding() {
    // Here you would save the data to your backend or local storage
    print('Onboarding Finished!');
    print('Username: ${data.value.username}');
    print('Gender: ${data.value.gender}');

    // Navigate to the main app screen using GetX navigation
    // Get.offAll(() => DashboardScreen());
  }
}