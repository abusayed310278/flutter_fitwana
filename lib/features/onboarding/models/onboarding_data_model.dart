// This file is unchanged.

enum Gender { male, female }
enum TrainingLevel { medium, advanced }
enum NutritionKnowledge { basic, medium, advanced }
enum TrainingLocation { gym, home, outdoor, noPreference }

class OnboardingDataModel {
  String? username;
  Gender? gender;
  List<String> healthConditions = [];
  List<String> preferredWorkouts = [];
  TrainingLocation? trainingLocation;
  TrainingLevel? trainingLevel;
  NutritionKnowledge? nutritionKnowledge;

  OnboardingDataModel();
}