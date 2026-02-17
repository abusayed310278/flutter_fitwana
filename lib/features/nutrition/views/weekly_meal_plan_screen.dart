import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/nutrition/models/meal_plan_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/nutrition_controller.dart';

// --- CONSTANTS ---
const Color kPrimaryColor = Color(0xFF0D5D5D);
const Color kBackgroundColor = Color(0xFFF7F8F8);
const Color kCardBackgroundColor = Colors.white;
const Color kTextColorPrimary = Color(0xFF1E232C);
const Color kTextColorSecondary = Color(0xFF838BA1);

class WeeklyMealPlanScreen extends StatelessWidget {
  final MealPlanModel mealPlanModel;
  final int mealPlanIndex;
  WeeklyMealPlanScreen({Key? key, required this.mealPlanModel, required this.mealPlanIndex}) : super(key: key);
  // final NutritionController nutritionController = Get.put(NutritionController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weekly Meal Plan'),
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Meal plan header
            _buildMealPlanHeader(mealPlanModel.data![mealPlanIndex]),
            const SizedBox(height: 24.0),

            // Weekly schedule header
            const Text(
              'This Week\'s Plan',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16.0),

            // Display schedule for each day of the week
            for (int day = 1; day <= 7; day++)
              _buildDaySchedule(mealPlanModel.data![mealPlanIndex], day),
          ],
        ),
      )
    );
  }

  Widget _buildMealPlanHeader(MealPlanData mealPlan) {
    final firstMealPlan = mealPlan; // Taking the first meal plan for display

    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: kCardBackgroundColor,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10.0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Meal plan icon
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: kPrimaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(30.0),
                ),
                child: const Icon(Icons.restaurant, size: 30, color: kPrimaryColor),
              ),
              const SizedBox(width: 16.0),
              // Meal plan title and goal
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      firstMealPlan.title!,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      firstMealPlan.goal!.replaceAll('_', ' ').capitalizeFirst!,
                      style: const TextStyle(
                        fontSize: 16,
                        color: kTextColorSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16.0),
          // Meal plan stats
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem(Icons.calendar_today, '${firstMealPlan.durationDays} days'),
              _buildStatItem(Icons.local_fire_department, '${firstMealPlan.totalCalories} cal/day'),
              _buildDifficultyChip(firstMealPlan.difficulty.toString()),
            ],
          ),

        ],
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 20, color: kPrimaryColor),
        const SizedBox(width: 6.0),
        Text(
          text,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildDifficultyChip(String difficulty) {
    Color color = kTextColorSecondary;
    if (difficulty == 'easy') {
      color = Colors.green;
    } else if (difficulty == 'medium') {
      color = Colors.orange;
    } else if (difficulty == 'hard') {
      color = Colors.red;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        difficulty.capitalizeFirst!,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildDaySchedule(MealPlanData mealPlan, int day) {
    final daySchedule = mealPlan.mealRecipes?.where((recipe) {
      return int.parse(recipe.dayOfWeek ?? '0') == day;
    }).toList();

    if (daySchedule == null || daySchedule.isEmpty) {
      return const SizedBox.shrink();
    }

    final breakfast = _getRecipesFromMealType(daySchedule, 'breakfast');
    final lunch = _getRecipesFromMealType(daySchedule, 'lunch');
    final dinner = _getRecipesFromMealType(daySchedule, 'dinner');

    return Container(
      margin: const EdgeInsets.only(bottom: 20.0),
      decoration: BoxDecoration(
        color: kCardBackgroundColor,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 8.0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Day header
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: kPrimaryColor.withOpacity(0.05),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16.0)),
            ),
            child: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: kPrimaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '$day',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12.0),
                Text(
                  _getDayName(day),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Meals
          if (breakfast.isNotEmpty) ...[
            _buildMealSection('Breakfast', breakfast),
          ],
          if (lunch.isNotEmpty) ...[
            _buildMealSection('Lunch', lunch),
          ],
          if (dinner.isNotEmpty) ...[
            _buildMealSection('Dinner', dinner),
          ],
        ],
      ),
    );
  }

  Widget _buildMealSection(String mealType, List<Recipe> recipes) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(16.0, 12.0, 16.0, 8.0),
          child: Text(
            mealType,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: kPrimaryColor,
            ),
          ),
        ),
        for (var recipe in recipes) _buildRecipeItem(recipe),
      ],
    );
  }

  Widget _buildRecipeItem(Recipe recipe) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 12.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: kBackgroundColor,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Row(
        children: [
          // Recipe icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: kPrimaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: const Icon(Icons.restaurant, size: 20, color: kPrimaryColor),
          ),
          const SizedBox(width: 12.0),
          // Recipe name and calories
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  recipe.title!,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2.0),
                Text(
                  '${recipe.calories} cal',
                  style: const TextStyle(
                    fontSize: 14,
                    color: kTextColorSecondary,
                  ),
                ),
              ],
            ),
          ),
          // View details button
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios, size: 16),
            onPressed: () {
              Get.toNamed(AppRoutes.recipeDetails, arguments: recipe);

            },
          ),
        ],
      ),
    );
  }

  String _getDayName(int day) {
    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return day <= days.length ? days[day - 1] : 'Day $day';
  }

  List<Recipe> _getRecipesFromMealType(List<MealRecipes> mealRecipes, String mealType) {
    return mealRecipes
        .where((recipe) => recipe.mealType == mealType)
        .map((mealRecipe) => mealRecipe.recipe!)
        .toList();
  }
}
