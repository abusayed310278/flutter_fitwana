  import 'dart:convert';

  import 'package:fitwnata_app/core/constants/api_constants.dart';
  import 'package:fitwnata_app/core/routes/app_pages.dart';
  import 'package:fitwnata_app/features/nutrition/models/meal_plan_model.dart';
  import 'package:fitwnata_app/network/data_handling.dart';
  import 'package:fitwnata_app/services/storage_service.dart';
  import 'package:get/get.dart';
  import 'package:flutter/material.dart';
  import '../../subscription/services/subscription_service.dart';
  import '../../../core/models/api_response.dart';

  class NutritionController extends GetxController {
    final SubscriptionService _subscriptionService = SubscriptionService();
    HttpNetworkService httpNetworkService = HttpNetworkService();
    final StorageService _storageService = StorageService.instance;
    // Observable variables
    final isLoading = false.obs;

    final mealPlan =MealPlanModel().obs;
    final pagination =Pagination().obs;
    final currentPage = 1.obs;
    final hasMorePages = true.obs;
    final subscriptionRequired = false.obs;
    final subscriptionMessage = ''.obs;
    final isFreePlan = ''.obs;
    final currentTier = ''.obs;
    final requiredTier = ''.obs;
    final hasActiveSubscription = false.obs;
    final isCheckingSubscription = false.obs;

    @override
    void onInit() {
      super.onInit();
      checkSubscriptionStatus();
      loadMealPlans();

    }

    /// Check if user has an active subscription
    Future<void> checkSubscriptionStatus() async {

      try {
        isCheckingSubscription.value = true;

        final subscriptionData = await _subscriptionService.getCurrentSubscription();
        // Check if subscription is active
        print(subscriptionData);
        print("Current status: ${subscriptionData['status']}");

        final subscription = subscriptionData['subscription'];
        // final stripeId = subscription?['stripe_id']?.toString();
        //
        // if (stripeId == null) {
        //   // No stripe_id found, treat as free user
        //   isFreePlan.value = "true";
        //   print("Stripe ID is null → Free user");
        // } else if (stripeId.startsWith('sub_')) {
        //   isFreePlan.value = "false"; // Premium user
        //   print("User has subscription → Premium");
        // } else if (stripeId.startsWith('free_')) {
        //   isFreePlan.value = "true"; // Free user
        //   print("User has free plan → Free");
        // } else {
        //   isFreePlan.value = "true"; // Unknown pattern, treat as free
        //   print("Unknown stripe ID pattern: $stripeId → Defaulting to free");
        // }
        //
        // print("isFreePlan: ${isFreePlan.value}");
        if (subscriptionData['status'].toString() == 'active') {
          hasActiveSubscription.value = true;

          print("do i get here my subscription status");
        } else {
          hasActiveSubscription.value = false;
          // Set subscription required flag if no active subscription
          subscriptionRequired.value = false;
          subscriptionMessage.value = 'Premium subscription required to access this content';

        }
      } catch (e) {
        print('Failed to check subscription status: $e');
        // If we can't check subscription status, assume no active subscription
        hasActiveSubscription.value = false;
        subscriptionRequired.value = false;
        subscriptionMessage.value = 'Premium subscription required to access this content';
      } finally {
        isCheckingSubscription.value = false;
      }
    }

    /// Load all meal plans with pagination
    Future<void> loadMealPlans({String? goal, String? difficulty}) async {
      try {
        String? token = _storageService.getAuthToken();
        isLoading.value = true;
        subscriptionRequired.value = false; // Reset subscription error state
        final result = await httpNetworkService.get(
          ApiConstants.baseUrl+ApiConstants.nutritionMealPlans+"?page=${currentPage.value}",
              headers: {
            "Accept": "Application/json",
            "Authorization": "Bearer $token",
        },
          showSnackbarOnError: true,
          showLoader: false,
          showSnackbarOnSuccess: false

        );
        if (currentPage.value == 1) {
          mealPlan.value = MealPlanModel.fromJson(result);
          print("what data i get here${mealPlan.value.data![0].title}");
        } else {
          mealPlan.value.data!.addAll(mealPlan.value.data!);
        }

        pagination.value = mealPlan.value.pagination!;
        // hasMorePages.value = mealPlan.value.pagination!.hasMorePages;
      } on SubscriptionRequiredException catch (e) {
        // Handle subscription required error
        subscriptionRequired.value = true;
        subscriptionMessage.value = e.message;
        currentTier.value = e.currentTier;
        requiredTier.value = e.requiredTier;

        Get.snackbar(
          'Subscription Required',
          e.message,
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
      } catch (e,s) {
        print(e);
        print(s);
        // Get.snackbar(
        //   'Error',
        //   'Failed to load meal plans: ${e.toString()}',
        //   backgroundColor: Colors.red,
        //   colorText: Colors.white,
        // );
      } finally {
        isLoading.value = false;
      }
    }

    /// Load more meal plans for pagination
    Future<void> loadMoreMealPlans({String? goal, String? difficulty}) async {
      if (isLoading.value) return;

      currentPage.value++;
      await loadMealPlans(goal: goal, difficulty: difficulty);
    }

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