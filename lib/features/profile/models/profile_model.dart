import '../../auth/models/user_model.dart';

/// Profile model for user profile management
class Profile {
  final int id;
  final int userId;
  final String? username;
  final String? gender;
  final dynamic phone;
  final double? weightKg;
  final double? heightCm;
  final String? dateOfBirth;
  final List<String>? healthConditions;
  final List<String>? preferredWorkoutTypes;
  final String? trainingLocation;
  final List<String>? fitnessGoals;
  final String? trainingLevel;
  final int? weeklyTrainingObjective;
  final List<String>? equipmentAvailability;
  final String? nutritionKnowledgeLevel;
  final String? preferredRecipeType;
  final bool onboardingCompleted;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? avatarUrl; // Old field for avatar URL
  final String? profileImageUrl; // New field for profile image URL

  Profile({
    required this.id,
    required this.userId,
    this.username,
    this.gender,
    this.phone,
    this.weightKg,
    this.heightCm,
    this.dateOfBirth,
    this.healthConditions,
    this.preferredWorkoutTypes,
    this.trainingLocation,
    this.fitnessGoals,
    this.trainingLevel,
    this.weeklyTrainingObjective,
    this.equipmentAvailability,
    this.nutritionKnowledgeLevel,
    this.preferredRecipeType,
    required this.onboardingCompleted,
    this.createdAt,
    this.updatedAt,
    this.avatarUrl, // Keep old field for backward compatibility
    this.profileImageUrl, // Add new field for profile image URL
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    try {
      print('do i get${json["phone"]}');

      return Profile(
        id: json['id'] as int,
        userId: int.parse(json['user_id'].toString()), // Handle string to int conversion
        username: json['username'] as String?,
        phone: json['phone'],
        gender: json['gender'] as String?,
        weightKg: _parseDouble(json['weight_kg']),
        heightCm: _parseDouble(json['height_cm']),
        dateOfBirth: json['date_of_birth'] as String?,
        healthConditions: json['health_conditions'] != null 
            ? List<String>.from(json['health_conditions'] as List)
            : null,
        preferredWorkoutTypes: json['preferred_workout_types'] != null
            ? List<String>.from(json['preferred_workout_types'] as List)
            : null,
        trainingLocation: json['training_location'] as String?,
        fitnessGoals: json['fitness_goals'] != null
            ? List<String>.from(json['fitness_goals'] as List)
            : null,
        trainingLevel: json['training_level'] as String?,
        weeklyTrainingObjective: json['weekly_training_objective'] as int?,
        equipmentAvailability: json['equipment_availability'] != null
            ? List<String>.from(json['equipment_availability'] as List)
            : null,
        nutritionKnowledgeLevel: json['nutrition_knowledge_level'] as String?,
        preferredRecipeType: json['preferred_recipe_type'] as String?,
        onboardingCompleted: json['onboarding_completed'] as bool? ?? false,
        createdAt: json['created_at'] != null 
            ? DateTime.parse(json['created_at'] as String)
            : null,
        updatedAt: json['updated_at'] != null
            ? DateTime.parse(json['updated_at'] as String)
            : null,
        avatarUrl: json['avatar_url'] as String?, // Parse old avatar URL field
        profileImageUrl: json['profile_image_url'] as String?, // Parse new profile image URL field
      );
    } catch (e) {
      print('Error creating Profile from JSON: $e');
      print('JSON data: $json');
      rethrow;
    }
  }

  /// Helper method to safely parse double values from dynamic JSON data
  static double? _parseDouble(dynamic value) {
    if (value == null) return null;
    
    try {
      if (value is num) {
        return value.toDouble();
      } else if (value is String) {
        return double.parse(value);
      }
    } catch (e) {
      print('Error parsing double value: $value, error: $e');
    }
    
    return null;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'username': username,
      'gender': gender,
      'phone': phone,
      'weight_kg': weightKg,
      'height_cm': heightCm,
      'date_of_birth': dateOfBirth,
      'health_conditions': healthConditions,
      'preferred_workout_types': preferredWorkoutTypes,
      'training_location': trainingLocation,
      'fitness_goals': fitnessGoals,
      'training_level': trainingLevel,
      'weekly_training_objective': weeklyTrainingObjective,
      'equipment_availability': equipmentAvailability,
      'nutrition_knowledge_level': nutritionKnowledgeLevel,
      'preferred_recipe_type': preferredRecipeType,
      'onboarding_completed': onboardingCompleted,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'avatar_url': avatarUrl, // Include old avatar URL in JSON
      'profile_image_url': profileImageUrl, // Include new profile image URL in JSON
    };
  }
}

/// Profile response model that includes both user and profile data
class ProfileResponse {
  final User user;
  final Profile? profile; // Made profile nullable

  ProfileResponse({
    required this.user,
    this.profile,
  });

  factory ProfileResponse.fromJson(Map<String, dynamic> json) {
    try {
      // Check if this is a direct user response (no nested user object)
      if (json.containsKey('id') && json.containsKey('name') && json.containsKey('email')) {
        // This is a direct user response, create ProfileResponse with null profile
        return ProfileResponse(
          user: User.fromJson(json),
          profile: null,
        );
      }
      
      // Handle the standard structure with nested user and profile objects
      return ProfileResponse(
        user: User.fromJson(json['user'] as Map<String, dynamic>),
        profile: json['profile'] != null 
            ? Profile.fromJson(json['profile'] as Map<String, dynamic>) 
            : null, // Handle null profile
      );
    } catch (e) {
      print('Error creating ProfileResponse from JSON: $e');
      print('JSON data: $json');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),
      'profile': profile?.toJson(),
    };
  }
}

/// Avatar response model for avatar upload endpoint
class AvatarResponse {
  final String avatarUrl;

  AvatarResponse({
    required this.avatarUrl,
  });

  factory AvatarResponse.fromJson(Map<String, dynamic> json) {
    return AvatarResponse(
      avatarUrl: json['avatar_url'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'avatar_url': avatarUrl,
    };
  }
}