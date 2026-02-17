import 'dart:async';

import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/workout/models/today_workout_model.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../services/workout_service.dart';
import '../../subscription/services/subscription_service.dart'; // Add this import
import '../../../core/models/api_response.dart'; // Add this import for SubscriptionRequiredException

class WorkoutController extends GetxController {
  final WorkoutService _workoutService = WorkoutService();
  final SubscriptionService _subscriptionService = SubscriptionService(); // Add subscription service

  // Observable variables
  final isLoading = false.obs;
  // final isLoadingWorkoutDetails = false.obs;
  final isLoadingTodaysWorkout = false.obs; // Add this for today's workout
  Rx<TodayWorkoutModel> todayWorkoutModel = TodayWorkoutModel().obs; // Add this for today's workout
  // final pagination = Rxn<WorkoutMetaData>();
  final currentPage = 1.obs;
  final hasMorePages = true.obs;
  final subscriptionRequired = false.obs;
  final subscriptionMessage = ''.obs;
  final currentTier = ''.obs;
  final requiredTier = ''.obs;
  final hasActiveSubscription = false.obs; // Add this to track subscription status
  final isCheckingSubscription = false.obs; // Add this to track subscription check status
  final isInitialized = false.obs; // Add this to track if controller has been initialized
  @override
  void onInit() {
    initialize();
    super.onInit();

  }

  /// Initialize the controller and load data when needed
  Future<void> initialize() async {
    // Always reinitialize when called, don't skip if already initialized
    isInitialized.value = true;
    await checkSubscriptionStatus();
    await loadTodaysWorkout(); // Load today's workout on init
  }

  /// Check if user has an active subscription
  Future<void> checkSubscriptionStatus() async {
    // Always check subscription status, don't skip even if already checking
    // This ensures we get the latest status when user returns to screen
    
    try {
      isCheckingSubscription.value = true;
      // Reset subscription status before checking
      hasActiveSubscription.value = false;
      subscriptionRequired.value = false;
      
      final subscriptionData = await _subscriptionService.getCurrentSubscription();
      // Check if subscription is active
      if (subscriptionData['status'] == 'active') {
        hasActiveSubscription.value = true;
        subscriptionRequired.value = false; // Reset subscription required flag
      } else {
        hasActiveSubscription.value = false;
        // Set subscription required flag if no active subscription
        subscriptionRequired.value = true;
        subscriptionMessage.value = 'Premium subscription required to access this content';
        currentTier.value = subscriptionData['plan']?['type'] ?? 'free';
        requiredTier.value = 'premium';
      }
    } catch (e) {
      print('Failed to check subscription status: $e');
      // If we can't check subscription status, assume no active subscription
      hasActiveSubscription.value = false;
      subscriptionRequired.value = true;
      subscriptionMessage.value = 'Premium subscription required to access this content';
      currentTier.value = 'free';
      requiredTier.value = 'premium';
    } finally {
      isCheckingSubscription.value = false;
    }
  }

  // /// Load all workouts with pagination
  // Future<void> loadWorkouts({String? level, int? duration}) async {
  //   try {
  //     if (isLoading.value) return;
  //
  //     isLoading.value = true;
  //     subscriptionRequired.value = false; // Reset subscription error state
  //
  //     final result = await _workoutService.getWorkouts(
  //       level: level,
  //       duration: duration,
  //       page: currentPage.value,
  //     );
  //
  //     if (currentPage.value == 1) {
  //       workouts.value = result.data;
  //     } else {
  //       workouts.addAll(result.data);
  //     }
  //
  //     pagination.value = result.pagination;
  //     hasMorePages.value = result.pagination.hasMorePages;
  //   } on SubscriptionRequiredException catch (e) {
  //     // Handle subscription required error
  //     subscriptionRequired.value = true;
  //     subscriptionMessage.value = e.message;
  //     currentTier.value = e.currentTier;
  //     requiredTier.value = e.requiredTier;
  //
  //     // Don't show snackbar here since we're showing dialog in the UI
  //     // The dialog will be shown by the UI when subscriptionRequired is true
  //   } catch (e) {
  //     // Don't show error if this is an explicit user action since we're showing dialog
  //     // Only show error in other cases
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
  //
  // /// Load more workouts for pagination
  // Future<void> loadMoreWorkouts({String? level, int? duration}) async {
  //   if (!hasMorePages.value || isLoading.value) return;
  //
  //   currentPage.value++;
  //   await loadWorkouts(level: level, duration: duration);
  // }
  //
  // /// Load recommended workouts - Modified to allow free users to see some content
  // Future<void> loadRecommendedWorkouts() async {
  //   try {
  //     if (isLoadingRecommended.value) return;
  //
  //     isLoadingRecommended.value = true;
  //     subscriptionRequired.value = false; // Reset subscription error state
  //
  //     final result = await _workoutService.getRecommendedWorkouts();
  //     recommendedWorkouts.value = result;
  //   } on SubscriptionRequiredException catch (e) {
  //     // Handle subscription required error - but still show free content if available
  //     subscriptionRequired.value = true;
  //     subscriptionMessage.value = e.message;
  //     currentTier.value = e.currentTier;
  //     requiredTier.value = e.requiredTier;
  //
  //     // Even if subscription is required, we might still have some free content
  //     // So we don't return here, we continue to show what we have
  //   } catch (e) {
  //     // Don't show error if this is an explicit user action since we're showing dialog
  //     // Only show error in other cases
  //   } finally {
  //     isLoadingRecommended.value = false;
  //   }
  // }

  /// Load today's workout - Modified to allow free users to see some content
  Future<void> loadTodaysWorkout() async {
    try {
      if (isLoadingTodaysWorkout.value) return;
      
      isLoadingTodaysWorkout.value = true;
      subscriptionRequired.value = false; // Reset subscription error state
      
      final result = await _workoutService.getTodaysWorkout();
      todayWorkoutModel.value = result;
    } on SubscriptionRequiredException catch (e) {
      // Handle subscription required error - but still show free content if available
      subscriptionRequired.value = true;
      subscriptionMessage.value = e.message;
      currentTier.value = e.currentTier;
      requiredTier.value = e.requiredTier;
      
      // Even if subscription is required, we might still have some free content
      // So we don't return here, we continue to show what we have
    } catch (e) {
      print('Failed to load today\'s workout: ${e.toString()}');
      // Don't show error to user as there might not be a workout for today
    } finally {
      isLoadingTodaysWorkout.value = false;
    }
  }

  // /// Load workout details by ID
  // Future<void> loadWorkoutDetails(int workoutId) async {
  //   try {
  //     if (isLoadingWorkoutDetails.value) return;
  //
  //     isLoadingWorkoutDetails.value = true;
  //     subscriptionRequired.value = false; // Reset subscription error state
  //
  //     final result = await _workoutService.getWorkoutDetails(workoutId);
  //     currentWorkout.value = result;
  //     workoutExercises.value = result.exercises;
  //   } on SubscriptionRequiredException catch (e) {
  //     // Handle subscription required error
  //     subscriptionRequired.value = true;
  //     subscriptionMessage.value = e.message;
  //     currentTier.value = e.currentTier;
  //     requiredTier.value = e.requiredTier;
  //
  //     // Don't show snackbar here since we're showing dialog in the UI
  //     // The dialog will be shown by the UI when subscriptionRequired is true
  //   } catch (e) {
  //     // Don't show error if this is an explicit user action since we're showing dialog
  //     // Only show error in other cases
  //   } finally {
  //     isLoadingWorkoutDetails.value = false;
  //   }
  // }
  //
  // /// Load workout exercises by workout ID
  // Future<void> loadWorkoutExercises(int workoutId) async {
  //   try {
  //     subscriptionRequired.value = false; // Reset subscription error state
  //
  //     final result = await _workoutService.getWorkoutExercises(workoutId);
  //     workoutExercises.value = result;
  //   } on SubscriptionRequiredException catch (e) {
  //     // Handle subscription required error
  //     subscriptionRequired.value = true;
  //     subscriptionMessage.value = e.message;
  //     currentTier.value = e.currentTier;
  //     requiredTier.value = e.requiredTier;
  //
  //     // Don't show snackbar here since we're showing dialog in the UI
  //     // The dialog will be shown by the UI when subscriptionRequired is true
  //   } catch (e) {
  //     // Don't show error if this is an explicit user action since we're showing dialog
  //     // Only show error in other cases
  //   }
  // }

  /// Mark workout as completed
  Future<bool> markWorkoutAsCompleted(String assignmentId,String exerciseId) async {
    try {
      subscriptionRequired.value = false; // Reset subscription error state
      
      await _workoutService.markWorkoutAsCompleted(assignmentId,exerciseId);
      // Don't show success snackbar since we're showing dialog
      return true;
    } on SubscriptionRequiredException catch (e) {
      // Handle subscription required error
      subscriptionRequired.value = true;
      subscriptionMessage.value = e.message;
      currentTier.value = e.currentTier;
      requiredTier.value = e.requiredTier;
      
      // Don't show snackbar here since we're showing dialog in the UI
      // The dialog will be shown by the UI when subscriptionRequired is true
      return false;
    } catch (e) {
      // Don't show error if this is an explicit user action since we're showing dialog
      // Only show error in other cases
      return false;
    }
  }
  Future<bool> startWorkout(String assignmentId,String exerciseId) async {
    try {
      subscriptionRequired.value = false; // Reset subscription error state

      await _workoutService.startWorkout(assignmentId,exerciseId);
      // Don't show success snackbar since we're showing dialog
      return true;
    } on SubscriptionRequiredException catch (e) {
      // Handle subscription required error
      subscriptionRequired.value = true;
      subscriptionMessage.value = e.message;
      currentTier.value = e.currentTier;
      requiredTier.value = e.requiredTier;

      // Don't show snackbar here since we're showing dialog in the UI
      // The dialog will be shown by the UI when subscriptionRequired is true
      return false;
    } catch (e) {
      // Don't show error if this is an explicit user action since we're showing dialog
      // Only show error in other cases
      return false;
    }
  }
  //
  // /// Refresh workouts
  // Future<void> refreshWorkouts() async {
  //   currentPage.value = 1;
  //   await loadWorkouts();
  // }
  //
  // /// Refresh recommended workouts
  // Future<void> refreshRecommendedWorkouts() async {
  //   await loadRecommendedWorkouts();
  // }

  /// Navigate to subscription screen
  void navigateToSubscription() {
    Get.toNamed(AppRoutes.subscription);
  }
  
  /// Check if subscription is required and navigate to subscription screen
  void handleSubscriptionRequired() {
    if (subscriptionRequired.value) {
      navigateToSubscription();
    }
  }
}

class WorkoutExecutionController extends GetxController {
  RxDouble progress = 0.0.obs;
  RxBool isRunning = false.obs;
  Timer? timer;

  void startWorkout(String assessmentId,Exercises exercise) {
    if (isRunning.value) return; // prevent multiple starts

    int duration = int.tryParse(exercise.durationSeconds?.toString() ?? "0") ?? 0;
    int elapsed = 0;

    // 🚀 API CALL: Start workout here
    print("➡️ HIT START WORKOUT API for exercise ${exercise.id}");
    Get.find<WorkoutController>().startWorkout(assessmentId,exercise.id.toString());

    progress.value = 0;
    isRunning.value = true;

    timer = Timer.periodic(const Duration(seconds: 1), (t) async{
      elapsed++;
      progress.value = elapsed / duration;

      if (elapsed >= duration) {
        t.cancel();
        progress.value = 1.0;
        isRunning.value = false;

        // 🚀 API CALL: Complete workout here
        print("✅ HIT COMPLETE WORKOUT API for exercise ${exercise.id}");
      final isTrue  =await Get.find<WorkoutController>().markWorkoutAsCompleted(assessmentId,exercise.id.toString());
        if(isTrue== true){
          Get.find<WorkoutController>().loadTodaysWorkout();
          Get.close(1);
        }
      }
    });
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }
}
