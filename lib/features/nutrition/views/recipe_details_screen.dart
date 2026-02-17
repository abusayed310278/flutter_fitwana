import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/features/nutrition/models/meal_plan_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RecipeDetailsScreen extends StatelessWidget {
  final Recipe recipe = Get.arguments; // Accessing the recipe data passed to this screen

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Details'),
        backgroundColor: AppColors.kPrimaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Recipe Image with placeholder for null or 404
            ClipRRect(
              borderRadius: BorderRadius.circular(16.0),
              child: Image.network(
                recipe.imageUrl ?? 'https://via.placeholder.com/400', // Placeholder image if URL is null
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) {
                    return child;
                  } else {
                    return const Center(child: CircularProgressIndicator());
                  }
                },
                errorBuilder: (context, error, stackTrace) {
                  return const Center(child: Icon(Icons.image_not_supported, size: 50)); // Icon for error state (404)
                },
              ),
            ),
            const SizedBox(height: 16.0),

            // Recipe Title
            Text(
              recipe.title!,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.kTextColorPrimary,
              ),
            ),
            const SizedBox(height: 8.0),

            // Recipe Description with a clean font
            Text(
              recipe.description ?? "No description available.",
              style: const TextStyle(
                fontSize: 16,
                color: AppColors.kTextColorSecondary,
              ),
            ),
            const SizedBox(height: 12.0),

            // Nutritional Information
            _buildNutritionalInfo(),

            // Ingredients Section
            _buildSectionTitle('Ingredients'),
            const SizedBox(height: 8.0),
            _buildIngredientsList(),

            // Instructions Section
            _buildSectionTitle('Instructions'),
            const SizedBox(height: 8.0),
            _buildInstructionsList(),
          ],
        ),
      ),
    );
  }

  // Nutritional Info with Cards for each nutritional element
  Widget _buildNutritionalInfo() {
    return GridView.count(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true, // To make sure the grid does not take up more space than necessary
      crossAxisCount: 2, // Number of columns in the grid
      mainAxisSpacing: 2, // Space between rows
      crossAxisSpacing: 2, // Space between columns
      childAspectRatio: 3, // Aspect ratio for each item (height/width)
      children: [
        _buildStatItem(Icons.local_fire_department, '${recipe.calories??"N/A"} cal'),
        _buildStatItem(Icons.accessibility, '${recipe.protein??"N/A"} g Protein'),
        _buildStatItem(Icons.fastfood, '${recipe.carbs??"N/A"} g Carbs'),
        _buildStatItem(Icons.food_bank, '${recipe.fat??"N/A"} g Fat'),
        _buildStatItem(Icons.timer_rounded, '${recipe.prepTime??"N/A"} prep (min)'),
        _buildStatItem(Icons.person, '${recipe.servings??"N/A"} serving'),
        _buildStatItem(Icons.timer_rounded, '${recipe.cookTime??"N/A"} cook (min)'),
      ],
    );
  }

  // Helper for displaying each stat in a "card" style


// Helper for displaying each stat in a "card" style
  Widget _buildStatItem(IconData icon, String text) {
    return Card(
      color: AppColors.kPrimaryColor.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      elevation: 0.0, // Added slight elevation to the card
      child: Padding(
        padding: const EdgeInsets.only(left: 15,right: 15),
        child: Row(
          children: [
            Icon(icon, size: 20, color: AppColors.kPrimaryColor),
            const SizedBox(width: 8.0),
            Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.kPrimaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
  // Ingredients Section: Each ingredient in a numbered list with card
  Widget _buildIngredientsList() {
    return Card(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      elevation: 2.0,
      margin: const EdgeInsets.only(bottom: 8.0),
      child: SizedBox(width: Get.width,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: recipe.ingredients!.asMap().entries.map((entry) {
              int index = entry.key + 1; // To display numbers starting from 1
              String ingredient = entry.value;

              return Padding(
                padding: const EdgeInsets.only(bottom: 6.0),
                child: Text(
                  "$index. $ingredient",
                  style: const TextStyle(
                    fontSize: 16,
                    color: AppColors.kTextColorSecondary,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  // Instructions Section: Each instruction in a numbered list with card
  Widget _buildInstructionsList() {
    return Card(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      elevation: 2.0,
      margin: const EdgeInsets.only(bottom: 8.0),
      child: SizedBox(width: Get.width,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: recipe.instructions!.asMap().entries.map((entry) {
              int index = entry.key + 1; // To display numbers starting from 1
              String instruction = entry.value;

              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Text(
                  "$index. $instruction",
                  style: const TextStyle(
                    fontSize: 16,
                    color: AppColors.kTextColorSecondary,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  // Section Title with a larger font size
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.kTextColorPrimary,
      ),
    );
  }
}
