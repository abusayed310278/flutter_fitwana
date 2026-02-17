import 'package:fitwnata_app/core/components/custom_snackbar_widget.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/onboarding_models.dart';
import '../services/onboarding_service.dart';
import '../../../core/models/api_response.dart';
import '../../../services/storage_service.dart';

class OnboardingApiController extends GetxController {
  final OnboardingService _onboardingService = OnboardingService();
  // FIXED: Access StorageService instance correctly
  late final StorageService _storageService;

  // Observable variables
  final isLoading = false.obs;
  final currentStep = 0.obs;
  final questions = <OnboardingQuestion>[].obs;
  final recommendations = Rxn<OnboardingRecommendations>();
  
  // Error message for UI display
  final errorMessage = ''.obs;

  // Onboarding data
  final onboardingData = OnboardingData(
    username: '',
    gender: '',
    healthConditions: [],
    preferredWorkoutTypes: [],
    trainingLocation: '',
    fitnessGoals: [],
    trainingLevel: '',
    weeklyTrainingObjective: '',
    equipmentAvailability: [],
    nutritionKnowledgeLevel: '',
    preferredRecipeType: '',
    weightKg: 0.0,
    heightCm: 0.0,
  ).obs;

  // Form data (reactive variables)
  final selectedGender = ''.obs;
  final selectedWorkouts = <String>[].obs;
  final selectedHealthCondition = ''.obs;
  final selectedTrainingLocation = ''.obs;
  final selectedTrainingLevel = ''.obs;
  final selectedNutritionKnowledge = ''.obs;
  final selectedFitnessGoals = <String>[].obs;
  final selectedEquipment = <String>[].obs;
  final selectedRecipeType = ''.obs;
  final weeklyObjective = ''.obs;
  final userWeight = 30.0.obs;
  final userHeight = 100.0.obs;
  final username = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // FIXED: Initialize StorageService correctly
    _storageService = StorageService.instance;
    loadOnboardingQuestions();
  }

  /// Load onboarding questions from API
  Future<void> loadOnboardingQuestions() async {
    try {
      isLoading.value = true;
      final questionsList = await _onboardingService.getOnboardingQuestions();
      questions.value = questionsList;
      print("questions${questions[0].id}");
    } catch (e) {
      // Don't show error messages during onboarding as it doesn't require authentication
      print('Error loading onboarding questions: $e');
      // Silently handle the error - onboarding should still work without questions from API
    } finally {
      isLoading.value = false;
    }
  }

  /// Save onboarding data to local storage (NEW METHOD)
  Future<OnboardingData> saveOnboardingDataLocally() async {
    try {
      // Create onboarding data object
      final data = OnboardingData(
        username: username.value,
        gender: selectedGender.value.toLowerCase().toString(),
        healthConditions: [selectedHealthCondition.value],
        preferredWorkoutTypes: selectedWorkouts.toList(),
        trainingLocation: selectedTrainingLocation.value.toLowerCase().toString(),
        fitnessGoals: selectedFitnessGoals.toList(),
        trainingLevel: selectedTrainingLevel.value.toLowerCase().toString(),
        weeklyTrainingObjective: weeklyObjective.value,
        equipmentAvailability: selectedEquipment.toList(),
        nutritionKnowledgeLevel: selectedNutritionKnowledge.value.toLowerCase().toString(),
        preferredRecipeType: selectedRecipeType.value,
        weightKg: userWeight.value,
        heightCm: userHeight.value,
      );

      // Save to local storage
      await _storageService.saveOnboardingData(data);
      print('Onboarding data saved to local storage');
      return data;
    } catch (e) {
      print('Error saving onboarding data locally: $e');
      rethrow;
    }
  }

  /// Submit onboarding data to API - modified to not send immediately
  Future<void> submitOnboardingData() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      // Create onboarding data object
      final data = OnboardingData(
        username: username.value,
        gender: selectedGender.value.toLowerCase().toString(),
        healthConditions: [selectedHealthCondition.value],
        preferredWorkoutTypes: selectedWorkouts.toList(),
        trainingLocation: selectedTrainingLocation.value.toLowerCase().toString(),
        fitnessGoals: selectedFitnessGoals.toList(),
        trainingLevel: selectedTrainingLevel.value.toLowerCase().toString(),
        weeklyTrainingObjective: weeklyObjective.value,
        equipmentAvailability: selectedEquipment.toList(),
        nutritionKnowledgeLevel: selectedNutritionKnowledge.value.toLowerCase().toString(),
        preferredRecipeType: selectedRecipeType.value,
        weightKg: userWeight.value,
        heightCm: userHeight.value,
      );

      // Save to local storage instead of sending to API immediately
      await _storageService.saveOnboardingData(data);

      // Load recommendations
      await loadRecommendations();

    } catch (e) {
      // Don't show error messages during onboarding as it doesn't require authentication
      print('Error submitting onboarding data: $e');
      // Silently handle the error - onboarding should still complete
    } finally {
      isLoading.value = false;
    }
  }

  /// Load personalized recommendations
  Future<void> loadRecommendations() async {
    try {
      isLoading.value = true;
      final recs = await _onboardingService.getRecommendations();
      recommendations.value = recs;
    } catch (e) {
      // Don't show error messages during onboarding as it doesn't require authentication
      print('Error loading recommendations: $e');
      // Silently handle the error - onboarding should still complete
    } finally {
      isLoading.value = false;
    }
  }

  /// Complete onboarding process
  Future<void> completeOnboarding() async {
    if (selectedNutritionKnowledge.value.isEmpty) {
      MySnackBar(title: "Missing Info", message: "Please select your nutrition knowledge level.", isError: true);
      return ;
    }
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      // Save onboarding data locally
  final onboardingData = await saveOnboardingDataLocally();

      // Mark onboarding as completed locally
      await _storageService.setOnboardingStatus(true);

      // Check if user is already logged in
      final accessToken = _storageService.getAuthToken();
      if (accessToken != null && accessToken.isNotEmpty) {
        // User is logged in, send onboarding data to API now

       final response=   await _onboardingService.sendOnboardingDataWithAuth(
              onboardingData,
            accessToken
          );

          // Clear onboarding data after successful submission
          // Note: We don't clear the onboarding status, as that's used to determine
          // if the user has completed onboarding

       if(response.status==true){
         print('Onboarding data sent to API successfully');
         Get.offAllNamed(AppRoutes.mainScreen);
       }else{

       }

        // Navigate to dashboard
      } else {
        // User not logged in, navigate to login screen where onboarding data will be sent to API
      }

    } catch (e) {
      // Don't show error messages during onboarding as it doesn't require authentication
      print('Error completing onboarding: $e');
      MySnackBar(title: "Error", message: "User name has already been taken", isError: true);
      currentStep.value =0;
      // Still navigate to login screen even if there was an error
    } finally {
      isLoading.value = false;
    }
  }

  /// Update selected gender
  void updateGender(String gender) {
    selectedGender.value = gender;
  }

  /// Toggle workout selection
  void toggleWorkout(String workout) {
    if (selectedWorkouts.contains(workout)) {
      selectedWorkouts.remove(workout);
    } else {
      selectedWorkouts.add(workout);
    }
  }

  /// Update health condition
  void updateHealthCondition(String condition) {
    selectedHealthCondition.value = condition;
  }

  /// Update training location
  void updateTrainingLocation(String location) {
    selectedTrainingLocation.value = location;
  }

  /// Update training level
  void updateTrainingLevel(String level) {
    selectedTrainingLevel.value = level;
  }

  /// Update nutrition knowledge
  void updateNutritionKnowledge(String knowledge) {
    selectedNutritionKnowledge.value = knowledge;
  }

  /// Toggle fitness goals
  void toggleFitnessGoal(String goal) {
    if (selectedFitnessGoals.contains(goal)) {
      selectedFitnessGoals.remove(goal);
    } else {
      selectedFitnessGoals.add(goal);
    }
  }

  /// Toggle equipment
  void toggleEquipment(String equipment) {
    if (selectedEquipment.contains(equipment)) {
      selectedEquipment.remove(equipment);
    } else {
      selectedEquipment.add(equipment);
    }
  }

  /// Update recipe type
  void updateRecipeType(String recipeType) {
    selectedRecipeType.value = recipeType;
  }

  /// Update weekly objective
  void updateWeeklyObjective(String objective) {
    weeklyObjective.value = objective;
  }

  /// Update weight
  void updateWeight(double weight) {
    userWeight.value = weight;
  }

  /// Update height
  void updateHeight(double height) {
    userHeight.value = height;
  }

  /// Update username
  void updateUsername(String name) {
    username.value = name;
  }

  /// Validate current step data
  bool validateCurrentStep() {
    switch (currentStep.value) {
      case 0: // Username & Gender
        if (username.value.isEmpty) {
          MySnackBar(title: "Missing Info", message: "Please enter your username.", isError: true);
          return false;
        }
        if (selectedGender.value.isEmpty) {
          MySnackBar(title: "Missing Info", message: "Please select your gender.", isError: true);
          return false;
        }
        return username.value.isNotEmpty && selectedGender.value.isNotEmpty;
      case 2: // Fitness info
        if (selectedHealthCondition.value.isEmpty) {
          MySnackBar(title: "Missing Info", message: "Please specify your health condition or choose None.", isError: true);
          return false;
        }
        return selectedHealthCondition.value.isNotEmpty;
      case 3: // Health conditions
        if (selectedWorkouts.isEmpty) {
          MySnackBar(title: "Missing Info", message: "Please select at least one workout type.", isError: true);
          return false;
        }
        return selectedWorkouts.isNotEmpty&&selectedHealthCondition.value.isNotEmpty;
      case 4: // Training preferences
        if (selectedTrainingLocation.value.isEmpty) {
          MySnackBar(title: "Missing Info", message: "Please select your preferred training location.", isError: true);
          return false;
        }
        return selectedTrainingLocation.value.isNotEmpty;
      case 5: // Training level
        if (selectedFitnessGoals.isEmpty) {
          MySnackBar(title: "Missing Info", message: "Please select at least one fitness goal.", isError: true);
          return false;
        }
        return selectedFitnessGoals.isNotEmpty;
      case 6: // Training level
        if (selectedTrainingLevel.value.isEmpty) {
          MySnackBar(title: "Missing Info", message: "Please select your training level.", isError: true);
          return false;
        }
        return selectedTrainingLevel.value.isNotEmpty;
      case 9: // Nutrition knowledge
        if (selectedNutritionKnowledge.value.isEmpty) {
          MySnackBar(title: "Missing Info", message: "Please select your nutrition knowledge level.", isError: true);
          return false;
        }
        return selectedNutritionKnowledge.value.isNotEmpty;

      default:
        return true;
    }
  }

  /// Move to next step
  void nextStep() {
    if (validateCurrentStep()) {
      if (currentStep.value < 9) {
        currentStep.value++;
        errorMessage.value = '';
      } else {
        submitOnboardingData();
      }
    } else {
      // Optional fallback for unexpected conditions
      errorMessage.value = 'Please complete all required fields to continue.';
    }
  }

  /// Move to previous step
  void previousStep() {
    if (currentStep.value > 0) {
      print("what i get here do i get minus?");


      currentStep.value--;
      if(currentStep.value ==1){
        currentStep.value--;

      }
      print(currentStep.value);
      // Clear error message when moving to previous step
      errorMessage.value = '';
    }else{
      print("what i get here");
    }
  }

  /// Handle API errors
  void _handleError(dynamic error) {
    String message = 'An unexpected error occurred';
    
    if (error is ApiException) {
      message = error.message;
    } else {
      message = error.toString();
    }

    // During onboarding, we don't show authentication errors to the user
    // Only show validation or other important errors
    if (!message.contains('401') && !message.contains('Unauthorized') && 
        !message.contains('authentication') && !message.contains('Authentication')) {
      errorMessage.value = message;
    }
    // For authentication errors, we silently handle them
    print('Onboarding error (not shown to user): $message');
  }
}