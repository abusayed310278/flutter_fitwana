/// Onboarding data model that matches the API requirements
class OnboardingData {
  final String username;
  final String gender;
  final List<String> healthConditions;
  final List<String> preferredWorkoutTypes;
  final String trainingLocation;
  final List<String> fitnessGoals;
  final String trainingLevel;
  final String weeklyTrainingObjective;
  final List<String> equipmentAvailability;
  final String nutritionKnowledgeLevel;
  final String preferredRecipeType;
  final double weightKg;
  final double heightCm;

  OnboardingData({
    required this.username,
    required this.gender,
    required this.healthConditions,
    required this.preferredWorkoutTypes,
    required this.trainingLocation,
    required this.fitnessGoals,
    required this.trainingLevel,
    required this.weeklyTrainingObjective,
    required this.equipmentAvailability,
    required this.nutritionKnowledgeLevel,
    required this.preferredRecipeType,
    required this.weightKg,
    required this.heightCm,
  });

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'gender': gender,
      'health_conditions': healthConditions,
      'preferred_workout_types': preferredWorkoutTypes,
      'training_location': trainingLocation,
      'fitness_goals': fitnessGoals,
      'training_level': trainingLevel,
      'weekly_training_objective': weeklyTrainingObjective,
      'equipment_availability': equipmentAvailability,
      'nutrition_knowledge_level': nutritionKnowledgeLevel,
      'preferred_recipe_type': preferredRecipeType,
      // 'weight_kg': weightKg,
      // 'height_cm': heightCm,
    };
  }
}

/// Onboarding question model
class OnboardingQuestion {
  final String id;
  final String title; // ✅ API gives "title", not "question"
  final String type;  // ✅ API gives "select", "multiselect", "text", "number"
  final List<String>? options;
  final bool required;
  final String? validation; // ✅ extra field in API

  OnboardingQuestion({
    required this.id,
    required this.title,
    required this.type,
    this.options,
    required this.required,
    this.validation,
  });

  factory OnboardingQuestion.fromJson(Map<String, dynamic> json) {
    // Normalize type: map API types to UI types
    String normalizedType;
    switch (json['type']) {
      case 'select':
        normalizedType = 'single_choice';
        break;
      case 'multiselect':
        normalizedType = 'multiple_choice';
        break;
      case 'text':
        normalizedType = 'text';
        break;
      case 'number':
        normalizedType = 'number';
        break;
      default:
        normalizedType = json['type'] ?? 'text';
    }

    return OnboardingQuestion(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      type: normalizedType,
      options: json['options'] != null ? List<String>.from(json['options']) : null,
      required: json['required'] ?? false,
      validation: json['validation'],
    );
  }
}


/// Onboarding recommendations model
class OnboardingRecommendations {
  final List<WorkoutRecommendation> workouts;
  final List<NutritionRecommendation> nutrition;
  final String personalizedMessage;

  OnboardingRecommendations({
    required this.workouts,
    required this.nutrition,
    required this.personalizedMessage,
  });

  factory OnboardingRecommendations.fromJson(Map<String, dynamic> json) {
    return OnboardingRecommendations(
      workouts: (json['workouts'] as List)
          .map((w) => WorkoutRecommendation.fromJson(w))
          .toList(),
      nutrition: (json['nutrition'] as List)
          .map((n) => NutritionRecommendation.fromJson(n))
          .toList(),
      personalizedMessage: json['personalized_message'] ?? '',
    );
  }
}

/// Workout recommendation model
class WorkoutRecommendation {
  final int id;
  final String name;
  final String description;
  final String level;
  final int duration;
  final String type;
  final String? imageUrl;

  WorkoutRecommendation({
    required this.id,
    required this.name,
    required this.description,
    required this.level,
    required this.duration,
    required this.type,
    this.imageUrl,
  });

  factory WorkoutRecommendation.fromJson(Map<String, dynamic> json) {
    return WorkoutRecommendation(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      level: json['level'],
      duration: json['duration'],
      type: json['type'],
      imageUrl: json['image_url'],
    );
  }
}

/// Nutrition recommendation model
class NutritionRecommendation {
  final int id;
  final String name;
  final String description;
  final String type;
  final int calories;
  final String? imageUrl;

  NutritionRecommendation({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.calories,
    this.imageUrl,
  });

  factory NutritionRecommendation.fromJson(Map<String, dynamic> json) {
    return NutritionRecommendation(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      type: json['type'],
      calories: json['calories'],
      imageUrl: json['image_url'],
    );
  }
}