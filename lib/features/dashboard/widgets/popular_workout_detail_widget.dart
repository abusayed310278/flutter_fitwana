import 'package:fitwnata_app/features/dashboard/model/popular_workout_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';

class PopularWorkoutDetailScreen extends StatelessWidget {
  const PopularWorkoutDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>;
    final PopularWorkouts workout = args["workout"];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Workout Details"),
        backgroundColor: AppColors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Workout Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: (workout.imageUrl != null && workout.imageUrl!.isNotEmpty)
                  ? Image.network(
                workout.imageUrl!,
                width: double.infinity,
                height: 220,
                fit: BoxFit.cover,
                // Handle broken or blank images
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: double.infinity,
                    height: 220,
                    color: AppColors.kLightGreyColor,
                    child: Image.asset("assets/images/image_not_found.png"),
                  );
                },
              )
                  : Container(
                width: double.infinity,
                height: 220,
                color: AppColors.kLightGreyColor,
                child: const Icon(
                  Icons.fitness_center,
                  size: 80,
                  color: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Title
            appText(
              workout.title ?? "Untitled Workout",
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),

            const SizedBox(height: 8),

            // Basic Info
            Row(
              children: [
                Chip(
                  label: Text(workout.type?.capitalize ?? ""),
                  backgroundColor: AppColors.backgroundColor2,
                ),
                const SizedBox(width: 8),
                Chip(
                  label: Text(workout.level?.capitalize ?? ""),
                  backgroundColor: AppColors.backgroundColor2,
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Stats row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatCard("Duration", "${workout.duration} min"),
                _buildStatCard("Calories", "${workout.caloriesBurned} kcal"),
                _buildStatCard("Equipment", workout.equipment ?? "None"),
              ],
            ),

            const SizedBox(height: 16),

            // Description
            if (workout.description != null)
              _buildSection("Description", workout.description!),

            // Instructions
            if (workout.instructions != null)
              _buildSection("Instructions", workout.instructions.toString()),

            // Tips
            if (workout.tips != null)
              _buildSection("Tips", workout.tips.toString()),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.backgroundColor2,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            appText(title, fontSize: 14, fontWeight: FontWeight.w500),
            const SizedBox(height: 4),
            appText(value, fontSize: 16, fontWeight: FontWeight.bold,maxLines: 1),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content) {

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.kLightGreyColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          appText(title, fontSize: 18, fontWeight: FontWeight.bold),
          const SizedBox(height: 6),
          appText(content, fontSize: 15, maxLines: 2000),
        ],
      ),
    );
  }
}
