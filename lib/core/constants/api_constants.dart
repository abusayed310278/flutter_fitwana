import 'dart:io';

import 'package:flutter/foundation.dart';

class ApiConstants {
  // Base URL
  // static const String baseUrl = 'https://fitw.devdioxide.com/api/v1';
  static String get baseUrl {
    const envBaseUrl = String.fromEnvironment('API_BASE_URL');
    if (envBaseUrl.isNotEmpty) {
      return envBaseUrl;
    }

    if (kIsWeb) {
      return 'http://localhost:8000/api/v1';
    }
    if (Platform.isAndroid) {
      // Android emulator host loopback
      return 'http://10.0.2.2:8000/api/v1';
    }

    // iOS simulator / macOS default
    return 'http://localhost:8000/api/v1';
  }

  // Authentication endpoints
  static const String register = '/register';
  static const String login = '/login';
  static const String guestLogin = '/guest-login';
  static const String logout = '/logout';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  static const String forgotPasswordOtp = '/forgot-password-otp';
  static const String resendPasswordOtp = '/resend-password-otp';
  static const String verifyPasswordOtp = '/verify-password-otp';
  static const String resetPasswordOtp = '/reset-password-otp';
  static const String socialLogin = '/social-login';
  static const String refreshToken = '/refresh-token';
  static const String user = '/user';

  // Onboarding endpoints
  static const String onboardingQuestions = '/onboarding/questions';
  static const String onboardingSubmit = '/onboarding/submit';
  static const String onboardingRecommendations = '/onboarding/recommendations';
  // static const String onboardingComplete = '/onboarding/complete';

  // Profile endpoints
  static const String profile = '/profile';
  static const String profileAvatar = '/profile/avatar';
  static const String profilePreferences = '/profile/preferences';
  static const String userProfile = '/profile/user-profile';
  static const String profilePaymentMethods =
      '/profile/payment-methods'; // Keep this one
  static const String profileCreateSetupIntent =
      '/profile/create-setup-intent'; // Fixed endpoint to match Laravel route

  // Subscription endpoints
  static const String subscription = '/subscription';
  static const String subscriptionSubscribe = '/subscription/subscribe';
  static const String subscriptionCancel = '/subscription/cancel';
  static const String subscriptionResume = '/subscription/resume';
  static const String subscriptionSwap = '/subscription/swap';
  static const String subscriptionUpdatePayment =
      '/subscription/update-payment';
  static const String subscriptionBillingHistory =
      '/subscription/billing-history';
  // Add the new endpoint for getting the latest payment method
  static const String subscriptionLatestPaymentMethod =
      '/subscription/latest-payment-method';
  static const String plans = '/plans';
  static const String planDetail = '/plans/{plan}';

  // Workout endpoints
  // New API of Workout API end point

  //dashboard workout

  static const String popularWorkout = '/dashboard';
  //this is todays workout API
  static const String workoutAPI = '/workout';
  static const String workoutCompleteAPI =
      '/workout/assignments/exercises/complete';
  static const String workoutStartAPI = '/workout/assignments/exercises/start';

  //-----------------------------------
  static const String workouts = '/workouts';
  static const String workoutsRecommended = '/workouts/recommended';
  static const String workoutsByLevel = '/workouts/by-level';
  static const String workoutsByType = '/workouts/by-type';
  // static const String workoutComplete = '/workouts/{workout}/complete';
  static const String workoutExercises = '/workouts/{workout}/exercises';
  static const String workoutDetail = '/workouts/{workout}';
  // static const String workoutToday = '/workouts/today'; // Add today's workout endpoint
  static const String exercises = '/exercises';
  static const String exerciseDetail = '/exercises/{exercise}';

  // Nutrition endpoints
  static const String nutritionMealPlans = '/meal-plans';
  static const String nutritionMealPlansRecommended =
      '/nutrition/meal-plans/recommended';
  static const String nutritionRecipes = '/nutrition/recipes';
  static const String nutritionWeeklyPlan = '/nutrition/weekly-plan';
  static const String nutritionRecipeFavorite =
      '/nutrition/recipes/{recipe}/favorite';
  static const String nutritionMealPlanDetail =
      '/nutrition/meal-plans/{meal_plan}';
  static const String nutritionRecipeDetail = '/nutrition/recipes/{recipe}';
  static const String nutritionMealPlanRecipes =
      '/nutrition/meal-plans/{meal_plan}/recipes';

  // Appointment endpoints
  static const String appointments = '/appointments';
  static const String appointmentsCoaches = '/appointments/coaches';
  static const String appointmentsCoachAvailability =
      '/appointments/coaches/{coach}/availability';
  static const String appointmentsUpcoming = '/appointments/upcoming';
  static const String appointmentsHistory = '/appointments/history';
  static const String appointmentDetail = '/appointments/{appointment}';
  static const String coachAvailabilities = '/coach-availabilities';
  static const String coachAvailabilityDetail = '/coach-availabilities/{coach}';

  // Shop endpoints
  static const String shopProducts = '/shop/products';
  static const String shopCategories = '/shop/categories';
  static const String shopCategoryProducts =
      '/shop/categories/{category}/products';
  static const String shopCartAdd = '/shop/cart/add';
  static const String shopCart = '/shop/cart';
  static const String shopRemoveItem = '/shop/cart/';
  static const String shopCheckout = '/shop/checkout';
  static const String shopOrders = '/shop/orders';
  static const String shopReviews = '/shop/reviews/store';
  static const String shopOrderDetail = '/shop/orders/{order}';
  static const String shopProductDetail = '/shop/products/{product}';
  static const String shopCategoryDetail = '/shop/categories/{category}';

  // Progress tracking endpoints
  static const String progressDashboard = '/progress/dashboard';
  static const String progressMeasurements = '/progress/measurements';
  static const String progressJournal = '/progress/journal';
  static const String progressJournalEntry = '/progress/journal/{entry}';
  static const String progressStats = '/progress/stats';
  static const String progressAchievements = '/progress/achievements';
  static const String progressMeasurementDetail =
      '/progress/measurements/{measurement}';

  // Content endpoints
  static const String contentFeatured = '/content/featured';
  static const String contentArticles = '/content/articles';
  static const String contentArticle = '/content/articles/{article}';
  static const String contentVideos = '/content/videos';
  static const String contentTips = '/content/tips';
  static const String contentArticleLike = '/content/articles/{article}/like';
  static const String contentArticleBookmark =
      '/content/articles/{article}/bookmark';
  static const String contentBookmarks = '/content/bookmarks';

  // Notification endpoints
  static const String notifications = '/notifications';
  static const String notificationRead = '/notifications/{notification}/read';
  static const String notificationsReadAll = '/notifications/read-all';
  static const String notificationsUnreadCount = '/notifications/unread-count';

  // Public endpoints
  static const String tracking = '/tracking';
  static const String onboardingStatus = '/onboarding/status';

  // Request timeouts
  static const int connectTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds
  static const int sendTimeout = 30000;

  static String trainerDashboard = "/coach/dashboard";
  static String coachInformation = "/coach/info";

  static String showCoachWorkout = "/coach/workout/index";
  static String createCoachWorkout = "/coach/workout/store";
  static String updateCoachWorkout = "/coach/workout/update";

  static String showCoachMealPlans = "/coach/mealplans/index";
  static String createCoachMealPlans = "/coach/mealplans/store";
  static String updateCoachMealPlans = "/coach/mealplans/update";

  static String showCoachExercise = "/coach/exercise/index";
  static String createCoachExercise = "/coach/exercise/store";
  static String updateCoachExercise = "/coach/exercise/update";

  static String showCoachRecipes = "/coach/recipes/index";
  static String createCoachRecipes = "/coach/recipes/store";
  static String updateCoachRecipes = "/coach/recipes/update";

  static String coachMessageSend = "/message/coach/send";
  static String coachMessageList = "/message/coach/list";

  static String customerMessageSend = "/message/customer/send";
  static String customerMessageList = "/message/customer/list";

  static String coachClientInfo(String id) => "/coach/client/info/$id";
}
