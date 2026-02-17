import 'package:fitwnata_app/features/auth/controllers/onboardingStatusController.dart';
import 'package:fitwnata_app/features/auth/views/forgot_password_otp_screen.dart';
import 'package:fitwnata_app/features/auth/views/login_screen.dart';
import 'package:fitwnata_app/features/booking/views/appointment_history_screen.dart';
import 'package:fitwnata_app/features/dashboard/controller/main_screen_controller.dart';
import 'package:fitwnata_app/features/dashboard/views/main_screen.dart';
import 'package:fitwnata_app/features/messaging/client_chat_list.dart';
import 'package:fitwnata_app/features/messaging/controller/client_chat_list_controller.dart';
import 'package:fitwnata_app/features/messaging/controller/message_controller.dart';
import 'package:fitwnata_app/features/messaging/message_screen.dart';
import 'package:fitwnata_app/features/nutrition/controllers/nutrition_controller.dart';
import 'package:fitwnata_app/features/nutrition/views/recipe_details_screen.dart';
import 'package:fitwnata_app/features/onboarding/views/onboarding_flow_screen.dart';
import 'package:fitwnata_app/features/profile/controllers/payment_controller.dart';
import 'package:fitwnata_app/features/profile/controllers/profile_controller.dart';
import 'package:fitwnata_app/features/profile/views/edit_profile_screen.dart';
import 'package:fitwnata_app/features/profile/views/payment_methods_screen.dart';
import 'package:fitwnata_app/features/profile/views/subscription_plan_screen.dart';
import 'package:fitwnata_app/features/shop/services/cart_service.dart';
import 'package:fitwnata_app/features/shop/views/checkout_screen.dart';
import 'package:fitwnata_app/features/shop/views/order_view/order_screen.dart';
import 'package:fitwnata_app/features/shop/views/shopping_cart_screen.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/assign_plan_view/assign_plan_screen.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/assign_plan_view/controller/assign_plan_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/exercise_plan/controller/create_edit_exercise_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/exercise_plan/controller/exercise_list_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/exercise_plan/create_edit_exercise_screen.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/meal_plan/controller/create_edit_meal_plan_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/meal_plan/controller/meal_plan_list_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/meal_plan/create_edit_meal_plan_screen.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/recipe_plan/controller/create_edit_recipe_plan_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/recipe_plan/controller/recipe_list_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/recipe_plan/create_edit_recipe_plan_screen.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/workout_plan/controller/create_edit_workout_plan_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/workout_plan/controller/workout_list_controller.dart';
import 'package:fitwnata_app/features/trainer/assign_plan/workout_plan/create_edit_workout_screen.dart';
import 'package:fitwnata_app/features/trainer/coach_profile_view/coach_profile_screen.dart';
import 'package:fitwnata_app/features/trainer/coach_profile_view/controller/coach_profile_controller.dart';
import 'package:fitwnata_app/features/trainer/trainer_dashboard/active_client_detail_view/active_client_detail_screen.dart';
import 'package:fitwnata_app/features/trainer/trainer_dashboard/active_client_detail_view/controller/active_client_detail_controller.dart';
import 'package:fitwnata_app/features/trainer/trainer_dashboard/controller/trainer_dashboard_controller.dart';
import 'package:fitwnata_app/features/trainer/trainer_dashboard/trainer_dashboard.dart';
import 'package:fitwnata_app/features/workout/controllers/workout_controller.dart';
import 'package:fitwnata_app/features/workout/views/workout_detail_screen.dart';
import 'package:fitwnata_app/features/workout/views/workout_list_screen.dart';
import 'package:fitwnata_app/features/workout/views/workout_screen.dart';
import 'package:fitwnata_app/splash_screen.dart';
import 'package:get/get.dart';

import '../../features/subscription/controllers/subscription_controller.dart';


// Import your pages/screens

class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String forgotPasswordOtp = '/forgotPasswordOtp';
  static const String onboarding = '/onboarding';
  static const String mainScreen = '/mainScreen';
  static const String subscription = '/subscription';
  static const String checkout = '/checkout';
  static const String bookAppointment = '/book-appointment';
  static const String editProfile = '/edit-profile';
  static const String appointmentsHistory = '/appointments';
  static const String workout = '/workout';
  static const String workouts = '/workouts';
  static const String workoutDetail = '/workout-detail';
  static const String paymentMethods = '/payment-methods';
  static const String orderScreen = '/order_screen';
  static const String recipeDetails = '/recipe_detail';

  static const String shoppingCart = "/shopping_cart";
  static const String trainerDashboard = "/trainerDashboard";

  static const String assignPlan = "/assignPlan";
  static const String createEditWorkout = "/createEditWorkout";
  static const String createEditExercise = "/createEditExercise";
  static const String createEditMealPlan = "/createMealPlan";
  static const String createEditRecipePlan = "/createRecipePlan";

  static String coachProfile = "/coachProfile";
  static String activeClientDetail = "/activeClientDetail";
  static String messageScreen = "/messageScreen";
  static String clientChatListScreen = "/clientChatListScreen";


// 🔁 Add more as needed
}
final List<GetPage> appPages = [
  GetPage(name: AppRoutes.splash, page: () => SplashScreen(),binding: BindingsBuilder(() {
    Get.put(OnboardingStatusController());

  },)),
  GetPage(name: AppRoutes.login, page: () => LoginScreen(),binding: BindingsBuilder(() {
  },)),
  GetPage(name: AppRoutes.forgotPasswordOtp, page: () => const ForgotPasswordOtpScreen()),
  GetPage(name: AppRoutes.onboarding, page: () => OnboardingFlowScreen()),
  GetPage(name: AppRoutes.mainScreen, page: () => MainScreen(),binding: BindingsBuilder(() {
    Get.put(MainScreenController());
    Get.put(ProfileController());
    Get.put(WorkoutController());

  },)),
  GetPage(name: AppRoutes.subscription, page: () => SubscriptionPlanScreen(),binding: BindingsBuilder(() {
    Get.put(PaymentController());
    Get.put(SubscriptionController());
  },)),
  GetPage(name: AppRoutes.checkout, page: () => const CheckoutScreen(cartItems: [])),
  GetPage(name: AppRoutes.shoppingCart, page: () => const ShoppingCartScreen()),
  GetPage(name: AppRoutes.orderScreen, page: () => const OrderScreen()),
  GetPage(name: AppRoutes.editProfile, page: () => EditProfileScreen()),
  GetPage(name: AppRoutes.appointmentsHistory, page: () => AppointmentHistoryScreen()),
  GetPage(name: AppRoutes.workout, page: () => WorkoutScreen(),arguments: BindingsBuilder(() {
    Get.create(() => WorkoutController());

  },)),
  GetPage(name: AppRoutes.workouts, page: () => WorkoutListScreen()),
  GetPage(name: AppRoutes.recipeDetails, page: () => RecipeDetailsScreen()),
  GetPage(name: AppRoutes.workoutDetail, page: () =>  WorkoutDetailScreen()),
  GetPage(name: AppRoutes.paymentMethods, page: () =>  PaymentMethodsScreen()),
  GetPage(name: AppRoutes.trainerDashboard, page: () =>  TrainerDashboard(),
    binding: BindingsBuilder(() {
      Get.put(TrainerDashboardController());
    },)
  ),
  GetPage(name: AppRoutes.coachProfile, page: () =>  CoachProfileScreen(),
    binding: BindingsBuilder(() {
      Get.put(CoachProfileController());
    },)
  ),
  GetPage(name: AppRoutes.messageScreen, page: () =>  MessageScreen(),
    binding: BindingsBuilder(() {
      Get.put(MessageController());
    },)
  ),
  GetPage(name: AppRoutes.clientChatListScreen, page: () =>  ClientChatList(),
      binding: BindingsBuilder(() {
        Get.put(ClientChatListController());
      },)
  ),
  GetPage(name: AppRoutes.activeClientDetail, page: () =>  ActiveClientDetailScreen(),
      binding: BindingsBuilder(() {
        Get.put(ActiveClientDetailController());
      },)
  ),
  GetPage(name: AppRoutes.assignPlan, page: () =>  AssignPlanScreen(),
      binding: BindingsBuilder(() {
        Get.put(AssignPlanController());
        Get.put(ExerciseListController());
        Get.put(RecipeListController());
        Get.put(WorkoutListController());
        Get.put(MealPlanListController());
      },)
  ),
  GetPage(name: AppRoutes.createEditWorkout, page: () =>  CreateEditWorkoutScreen(),
      binding: BindingsBuilder(() {
        Get.put(CreateEditWorkoutPlanController());
        Get.put(ExerciseListController());
      },)
  ),
  GetPage(name: AppRoutes.createEditExercise, page: () =>  CreateEditExerciseScreen(),
      binding: BindingsBuilder(() {
        Get.put(CreateEditExerciseController());
      },)
  ),

  GetPage(name: AppRoutes.createEditMealPlan, page: () =>  CreateEditMealPlanScreen(),
      binding: BindingsBuilder(() {
        Get.put(CreateEditMealPlanController());
        Get.put(RecipeListController());
      },)
  ),
  GetPage(name: AppRoutes.createEditRecipePlan, page: () =>  CreateEditRecipePlanScreen(),
      binding: BindingsBuilder(() {
        Get.put(CreateEditRecipePlanController());
      },)
  ),

];
