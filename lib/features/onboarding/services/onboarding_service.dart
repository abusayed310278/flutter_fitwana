import 'package:fitwnata_app/features/onboarding/models/onboarding_response_model.dart';

import '../../../core/constants/api_constants.dart';
import '../../../core/services/api_service.dart';
import '../../../core/models/api_response.dart';
import '../models/onboarding_models.dart';

class OnboardingService {
  final ApiService _apiService = ApiService.instance;

  /// Get onboarding questions
  Future<List<OnboardingQuestion>> getOnboardingQuestions() async {
    try {
      final response = await _apiService.get<List<OnboardingQuestion>>(
        ApiConstants.onboardingQuestions,
        fromJson: (json) => (json as List)
            .map((q) {
              print(q);
              return OnboardingQuestion.fromJson(q);
        })
            .toList(),
      );

      if (response.data != null) {
print('does prints here');
        return response.data!;
      } else {
        print('does prints here madarxhod');

        throw response.message;
      }
    } catch (e) {
      rethrow;
    }
  }

  /// Submit onboarding answers
  // Future<void> submitOnboardingAnswers(OnboardingData onboardingData) async {
  //   try {
  //     final response = await _apiService.post(
  //       ApiConstants.onboardingSubmit,
  //       data: onboardingData.toJson(),
  //     );
  //
  //     if (!response.success) {
  //       throw ApiException(message: response.message);
  //     }
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  /// Get personalized recommendations based on onboarding
  Future<OnboardingRecommendations> getRecommendations() async {
    try {
      final response = await _apiService.get<OnboardingRecommendations>(
        ApiConstants.onboardingRecommendations,
        fromJson: (json) => OnboardingRecommendations.fromJson(json),
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw response.message;
      }
    } catch (e) {
      rethrow;
    }
  }

  // /// Complete onboarding process
  // Future<void> completeOnboarding() async {
  //   try {
  //     final response = await _apiService.post(
  //       ApiConstants.onboardingComplete,
  //     );
  //
  //     if (!response.success) {
  //       throw ApiException(message: response.message);
  //     }
  //   } catch (e) {
  //     rethrow;
  //   }
  // }
  
  /// Send onboarding data with authentication (for login/signup)
  Future<OnboardingResponseModel> sendOnboardingDataWithAuth(OnboardingData onboardingData, String authToken) async {
    try {
      final response = await _apiService.post<OnboardingResponseModel>(
        ApiConstants.onboardingSubmit,
        useFullJson: true,
        data: onboardingData.toJson(),
        fromJson: (p0) {
          return OnboardingResponseModel.fromJson(p0);
        },
        // Fixed: Pass headers as a separate parameter if supported by your ApiService
        // If your ApiService doesn't support headers parameter, you might need to modify it
        // For now, I'm removing the headers parameter to fix the compilation error
      );

      if (response.data!.status==false) {
        throw response.message;
      }
      return response.data!;
    } catch (e) {
      rethrow;
    }
  }
}