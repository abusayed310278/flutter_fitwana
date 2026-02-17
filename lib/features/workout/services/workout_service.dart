import 'package:fitwnata_app/features/workout/models/today_workout_model.dart';
import 'package:get/get.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/services/api_service.dart';
import '../../../core/models/api_response.dart';

class WorkoutService {
  final ApiService _apiService = ApiService.instance;

  /// Get all workouts with optional filtering
  // Future<PaginatedWorkouts> getWorkouts({
  //   String? level,
  //   int? duration,
  //   int page = 1,
  // }) async
  // {
  //   try {
  //     final queryParameters = <String, dynamic>{};
  //     if (level != null) queryParameters['level'] = level;
  //     if (duration != null) queryParameters['duration'] = duration;
  //     queryParameters['page'] = page;
  //
  //     final response = await _apiService.get<PaginatedWorkouts>(
  //       ApiConstants.workouts,
  //       queryParameters: queryParameters,
  //       fromJson: (json) {
  //         if (json is Map<String, dynamic>) {
  //           // Check if this is a subscription error response
  //           if (json['subscription_required'] == true) {
  //             throw SubscriptionRequiredException(
  //               message: json['message'] ?? 'Premium subscription required',
  //               currentTier: json['current_tier'] ?? 'free',
  //               requiredTier: json['required_tier'] ?? 'premium',
  //               upgradeUrl: json['upgrade_url'] ?? '/subscription/plans',
  //             );
  //           }
  //           return PaginatedWorkouts.fromJson(json);
  //         } else {
  //           throw Exception('Unexpected JSON structure in workouts response data');
  //         }
  //       },
  //     );
  //
  //     if (response.success && response.data != null) {
  //       return response.data!;
  //     } else {
  //       throw ApiException(message: response.message);
  //     }
  //   } on SubscriptionRequiredException {
  //     rethrow; // Re-throw subscription exceptions
  //   } catch (e) {
  //     print('WorkoutService.getWorkouts error: $e');
  //     rethrow;
  //   }
  // }

  /// Get today's workout
  Future<TodayWorkoutModel> getTodaysWorkout() async {
    try {
      final response = await _apiService.get<TodayWorkoutModel>(
        ApiConstants.workoutAPI,
        useFullJson: true,
        fromJson: (json) {
          print("+what is the json${json}");
          if (json is Map<String, dynamic>) {
            print("is this prints when i get today workout mode ${json}");
            // Check if this is a subscription error response
            if (json['subscription_required'] == true) {
              throw SubscriptionRequiredException(
                message: json['message'] ?? 'Premium subscription required',
                currentTier: json['current_tier'] ?? 'free',
                requiredTier: json['required_tier'] ?? 'premium',
                upgradeUrl: json['upgrade_url'] ?? '/subscription/plans',
              );
            }
            // If there's no workout for today, return null
            return TodayWorkoutModel.fromJson(json);
          } else {
            throw Exception('Unexpected JSON structure in today\'s workout response data');
          }
        },
      );
      print("askldjaslkdjklasjdlkajskl${response.data}");
      if (response.data!=null) {
        return response.data!;
      } else {
        throw response.message;
      }
    } on SubscriptionRequiredException {
      rethrow; // Re-throw subscription exceptions
    } catch (e,s) {
      print('WorkoutService.getTodaysWorkout error: $e');
      print('WorkoutService.getTodaysWorkout error: $s');
      rethrow;
    }
  }

  /// Get recommended workouts
  Future<List<Workout>> getRecommendedWorkouts() async {
    try {
      final response = await _apiService.get<List<Workout>>(
        ApiConstants.workoutsRecommended,
        fromJson: (json) {
          if (json is Map<String, dynamic>) {
            // Check if this is a subscription error response
            if (json['subscription_required'] == true) {
              throw SubscriptionRequiredException(
                message: json['message'] ?? 'Premium subscription required',
                currentTier: json['current_tier'] ?? 'free',
                requiredTier: json['required_tier'] ?? 'premium',
                upgradeUrl: json['upgrade_url'] ?? '/subscription/plans',
              );
            }
            
            // If it's a successful response with data as list
            if (json['data'] is List) {
              List<Workout> workouts = [];
              for (var item in json['data']) {
                if (item is Map<String, dynamic>) {
                  workouts.add(Workout.fromJson(item));
                }
              }
              return workouts;
            }
            
            throw Exception('Unexpected JSON structure in recommended workouts response data');
          } else if (json is List) {
            List<Workout> workouts = [];
            for (var item in json) {
              if (item is Map<String, dynamic>) {
                workouts.add(Workout.fromJson(item));
              }
            }
            return workouts;
          } else {
            throw Exception('Unexpected JSON structure in recommended workouts response data');
          }
        },
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw response.message;
      }
    } on SubscriptionRequiredException {
      rethrow; // Re-throw subscription exceptions
    } catch (e) {
      print('WorkoutService.getRecommendedWorkouts error: $e');
      rethrow;
    }
  }

  /// Get workouts by level
  // Future<PaginatedWorkouts> getWorkoutsByLevel(String level, {int page = 1}) async {
  //   try {
  //     final response = await _apiService.get<PaginatedWorkouts>(
  //       '${ApiConstants.workoutsByLevel}/$level',
  //       queryParameters: {'page': page},
  //       fromJson: (json) {
  //         if (json is Map<String, dynamic>) {
  //           // Check if this is a subscription error response
  //           if (json['subscription_required'] == true) {
  //             throw SubscriptionRequiredException(
  //               message: json['message'] ?? 'Premium subscription required',
  //               currentTier: json['current_tier'] ?? 'free',
  //               requiredTier: json['required_tier'] ?? 'premium',
  //               upgradeUrl: json['upgrade_url'] ?? '/subscription/plans',
  //             );
  //           }
  //           return PaginatedWorkouts.fromJson(json);
  //         } else {
  //           throw Exception('Unexpected JSON structure in workouts by level response data');
  //         }
  //       },
  //     );
  //
  //     if (response.success && response.data != null) {
  //       return response.data!;
  //     } else {
  //       throw ApiException(message: response.message);
  //     }
  //   } on SubscriptionRequiredException {
  //     rethrow; // Re-throw subscription exceptions
  //   } catch (e) {
  //     print('WorkoutService.getWorkoutsByLevel error: $e');
  //     rethrow;
  //   }
  // }

  /// Get workout details by ID
  Future<Workout> getWorkoutDetails(int workoutId) async {
    try {
      final response = await _apiService.get<Workout>(
        ApiConstants.workoutDetail.replaceAll('{workout}', workoutId.toString()),
        fromJson: (json) {
          if (json is Map<String, dynamic>) {
            // Check if this is a subscription error response
            if (json['subscription_required'] == true) {
              throw SubscriptionRequiredException(
                message: json['message'] ?? 'Premium subscription required',
                currentTier: json['current_tier'] ?? 'free',
                requiredTier: json['required_tier'] ?? 'premium',
                upgradeUrl: json['upgrade_url'] ?? '/subscription/plans',
              );
            }
            return Workout.fromJson(json);
          } else {
            throw Exception('Unexpected JSON structure in workout details response data');
          }
        },
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw response.message;
      }
    } on SubscriptionRequiredException {
      rethrow; // Re-throw subscription exceptions
    } catch (e) {
      print('WorkoutService.getWorkoutDetails error: $e');
      rethrow;
    }
  }

  /// Get workout exercises by workout ID
  // Future<List<WorkoutExercise>> getWorkoutExercises(int workoutId) async {
  //   try {
  //     final response = await _apiService.get<List<WorkoutExercise>>(
  //       ApiConstants.workoutExercises.replaceAll('{workout}', workoutId.toString()),
  //       fromJson: (json) {
  //         if (json is Map<String, dynamic>) {
  //           // Check if this is a subscription error response
  //           if (json['subscription_required'] == true) {
  //             throw SubscriptionRequiredException(
  //               message: json['message'] ?? 'Premium subscription required',
  //               currentTier: json['current_tier'] ?? 'free',
  //               requiredTier: json['required_tier'] ?? 'premium',
  //               upgradeUrl: json['upgrade_url'] ?? '/subscription/plans',
  //             );
  //           }
  //
  //           // If it's a successful response with data as list
  //           if (json['data'] is List) {
  //             List<WorkoutExercise> exercises = [];
  //             for (var item in json['data']) {
  //               if (item is Map<String, dynamic>) {
  //                 exercises.add(WorkoutExercise.fromJson(item));
  //               }
  //             }
  //             return exercises;
  //           }
  //
  //           throw Exception('Unexpected JSON structure in workout exercises response data');
  //         } else if (json is List) {
  //           List<WorkoutExercise> exercises = [];
  //           for (var item in json) {
  //             if (item is Map<String, dynamic>) {
  //               exercises.add(WorkoutExercise.fromJson(item));
  //             }
  //           }
  //           return exercises;
  //         } else {
  //           throw Exception('Unexpected JSON structure in workout exercises response data');
  //         }
  //       },
  //     );
  //
  //     if (response.success && response.data != null) {
  //       return response.data!;
  //     } else {
  //       throw ApiException(message: response.message);
  //     }
  //   } on SubscriptionRequiredException {
  //     rethrow; // Re-throw subscription exceptions
  //   } catch (e) {
  //     print('WorkoutService.getWorkoutExercises error: $e');
  //     rethrow;
  //   }
  // }

  /// Mark workout as completed
  Future<bool> markWorkoutAsCompleted(String assignmentId,String exerciseId) async {
      final response = await _apiService.post(
        ApiConstants.workoutCompleteAPI,
        data: {
          "assignmentId": assignmentId,
          "exerciseId": exerciseId,
        },
      );

  return true;
  }
  Future<void> startWorkout(String assignmentId,String exerciseId) async {
    try {
      final response = await _apiService.post(
        ApiConstants.workoutStartAPI,
        data: {
          "assignmentId": assignmentId,
          "exerciseId": exerciseId,
        },
      );

      if (!response.success) {
        // Check if this is a subscription error response
        if (response.data != null && response.data is Map<String, dynamic>) {
          final data = response.data as Map<String, dynamic>;
          if (data['subscription_required'] == true) {
            throw SubscriptionRequiredException(
              message: data['message'] ?? 'Premium subscription required',
              currentTier: data['current_tier'] ?? 'free',
              requiredTier: data['required_tier'] ?? 'premium',
              upgradeUrl: data['upgrade_url'] ?? '/subscription/plans',
            );
          }
        }
        throw response.message;
      }
    } on SubscriptionRequiredException {
      rethrow; // Re-throw subscription exceptions
    } catch (e) {
      print('WorkoutService.markWorkoutAsCompleted error: $e');
      rethrow;
    }
  }
}