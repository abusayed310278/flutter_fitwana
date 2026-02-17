import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_image_picker.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/nutrition/models/meal_plan_model.dart';
import 'package:fitwnata_app/features/nutrition/views/weekly_meal_plan_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/nutrition_controller.dart';

// --- CONSTANTS ---
const Color kPrimaryColor = Color(0xFF0D5D5D);
const Color kBackgroundColor = Color(0xFFF7F8F8);
const Color kCardBackgroundColor = Colors.white;
const Color kTextColorPrimary = Color(0xFF1E232C);
const Color kTextColorSecondary = Color(0xFF838BA1);

class MealPlanScreen extends StatelessWidget {
  MealPlanScreen({Key? key}) : super(key: key);
  final NutritionController nutritionController = Get.put(NutritionController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal Plans'),
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
      ),
      body: Obx(() {
        // Show loading indicator while checking subscription status
        if (nutritionController.isCheckingSubscription.value) {
          return const Center(child: CircularProgressIndicator());
        }

        // Auto-redirect to subscription screen if no active subscription
        if (nutritionController.hasActiveSubscription.value==false &&
            nutritionController.subscriptionRequired.value==false) {
          // Use a small delay to ensure the UI is built before navigation
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Get.toNamed(AppRoutes.subscription);
          });
          // Show loading indicator while redirecting
          return const Center(child: CircularProgressIndicator());
        }

        // Show subscription required message if needed
        if (nutritionController.subscriptionRequired.value) {
          return _buildSubscriptionRequiredView(nutritionController);
        }
        if (nutritionController.isLoading.value) {
          return const Center(
              child: CircularProgressIndicator(color: AppColors.iconColor,));
        }

        final mealPlan = nutritionController.mealPlan.value.data;
        if (mealPlan == null || mealPlan.isEmpty) {
          return const Center(
            child: Text('Weekly meal plan not available'),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(mealPlan.length, (index) {
              return _buildMealPlanCard(nutritionController.mealPlan.value,index);
            },)


          ),
        );
      }),
    );
  }

  Widget _buildMealPlanCard(MealPlanModel mealPlanModel,int index) {
    final mealPlan = mealPlanModel.data![index];
    return Card(
      color: kCardBackgroundColor,
      margin: const EdgeInsets.only(bottom: 16.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
                onTap: () {
                  Get.to(FullScreenImagePage(imageProvider: NetworkImage(mealPlan.imageUrl!)));
                },
                child: Image.network(mealPlan.imageUrl!, fit: BoxFit.cover,height: 250,width: Get.width,)),
            const SizedBox(height: 8),
            Text(
              mealPlan.title!,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: kTextColorPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              mealPlan.description!,
              style: const TextStyle(
                fontSize: 14,
                color: kTextColorSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _buildDetailChip('Duration: ${mealPlan.durationDays} days')),
                const SizedBox(width: 8),
                Expanded(child: _buildDetailChip('Calories: ${mealPlan.totalCalories} kcal')),
              ],
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
               Get.to(()=> WeeklyMealPlanScreen(mealPlanModel: mealPlanModel, mealPlanIndex: index,));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.kPrimaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              child: const Text(
                'View Details',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailChip(String label) {
    return Chip(
      backgroundColor: kPrimaryColor.withOpacity(0.1),

      label: Text(
        label,
        style: const TextStyle(color: kPrimaryColor),
      ),
    );
  }

  Widget _buildSubscriptionRequiredView(NutritionController controller) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.lock,
              size: 60,
              color: kPrimaryColor,
            ),
            const SizedBox(height: 20),
            Text(
              controller.subscriptionMessage.value.isEmpty
                  ? 'Premium subscription required to access this content'
                  : controller.subscriptionMessage.value,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                controller.navigateToSubscription();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryColor,
                padding: const EdgeInsets.symmetric(
                    horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                'Upgrade Subscription',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
