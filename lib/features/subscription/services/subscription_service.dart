import 'package:fitwnata_app/core/components/custom_snackbar_widget.dart';
import 'package:fitwnata_app/features/profile/models/subscription_models.dart';
import 'package:fitwnata_app/network/data_handling.dart';
import 'package:fitwnata_app/network/http_network_service.dart';
import 'package:fitwnata_app/services/storage_service.dart';

import '../../../core/constants/api_constants.dart';
import '../../../core/services/api_service.dart';
import '../../../core/models/api_response.dart';
import '../models/plan_model.dart';

class SubscriptionService {
  final ApiService _apiService = ApiService.instance;
  final HttpNetworkServiceOLD _httpNetworkServiceOld = HttpNetworkServiceOLD();
  final HttpNetworkService _httpNetworkService = HttpNetworkService();
  final StorageService _storageService = StorageService.instance;
  /// Get all subscription plans
  Future<List<Plan>> getPlans() async {
    try {
      final response = await _apiService.get<List<Plan>>(
        ApiConstants.plans,
        fromJson: (json) {
          if (json is List) {
            List<Plan> plans = [];
            for (var item in json) {
              if (item is Map<String, dynamic>) {
                plans.add(Plan.fromJson(item));
              }
            }
            return plans;
          } else {
            throw Exception('Unexpected JSON structure in plans response data');
          }
        },
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw response.message;
      }
    } catch (e) {
      print('SubscriptionService.getPlans error: $e');
      rethrow;
    }
  }

  /// Get user's current subscription
  Future<Map<String, dynamic>> getCurrentSubscription() async {
    try {
      final response = await _apiService.get<Map<String, dynamic>>(
        ApiConstants.subscription,
        fromJson: (json) {
          if (json is Map<String, dynamic>) {
            return json;
          } else {
            throw Exception('Unexpected JSON structure in current subscription response data');
          }
        },
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw response.message;
      }
    } catch (e) {
      print('SubscriptionService.getCurrentSubscription error: $e');
      rethrow;
    }
  }

  /// Subscribe to a plan
  Future<Map<String, dynamic>> subscribeToPlan(String planId,String paymentMethodId) async {
    try {
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiConstants.subscriptionSubscribe,
        data: {'plan_id': planId,"payment_method": paymentMethodId},
        fromJson: (json) {
          if (json is Map<String, dynamic>) {
            return json;
          } else {
            throw Exception('Unexpected JSON structure in subscribe response data');
          }
        },
      );

      if (response.data != null) {
        return response.data!;
      } else {
        throw response.message;
      }
    } catch (e) {
      print('SubscriptionService.subscribeToPlan error: $e');
      MySnackBar(title: "Error", message: e.toString(), isError: true);
      rethrow;
    }
  }

  /// Cancel subscription
  Future<Map<String,dynamic>> cancelSubscription() async {
    try {
      final response = await _httpNetworkServiceOld.dio.get<Map<String, dynamic>>(
        ApiConstants.subscriptionCancel,
      );
print("what data i get${response.data}");
      if(response.data!=null){
       return response.data!;
      }else{
        return response.data!;

      }

    } catch (e) {
      print('SubscriptionService.cancelSubscription error: $e');
      rethrow;
    }
  }

  /// Resume subscription
  Future<Map<String, dynamic>> resumeSubscription() async {
    try {
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiConstants.subscriptionResume,
        fromJson: (json) {
          if (json is Map<String, dynamic>) {
            return json;
          } else {
            throw Exception('Unexpected JSON structure in resume subscription response data');
          }
        },
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw response.message;
      }
    } catch (e) {
      print('SubscriptionService.resumeSubscription error: $e');
      rethrow;
    }
  }

  Future<Map<String,dynamic>> swapSubscriptionPlan(String newPlanId) async {
    final token = _storageService.getAuthToken();
    try {
      final response = await _httpNetworkService.post(

        ApiConstants.baseUrl+ApiConstants.subscriptionSwap,
        body: {'plan_id': newPlanId},
        headers: {
          "Accept": "Application/json",
          "Authorization": "Bearer $token"
        },
        showLoader: false,
        showSnackbarOnError: true,
        showSnackbarOnSuccess: false,
      );
      print("what is the data after that${response["data"]}");
      if (response != null) {
        return response;
      } else {
        return response;
      }
    } catch (e,s) {
      print("eeeeee${e}");
      print("ssssss${s}");
      return {};
    }
  }

  /// Update payment method for subscription
  Future<Map<String, dynamic>> updatePaymentMethod(String paymentMethodId) async {
    try {
      print('=== STARTING SubscriptionService.updatePaymentMethod ===');
      print('Input paymentMethodId: $paymentMethodId');
      print('Calling subscription updatePaymentMethod API with paymentMethodId: $paymentMethodId');
      print('API endpoint: ${ApiConstants.subscriptionUpdatePayment}');
      print('Full URL: ${ApiConstants.baseUrl}${ApiConstants.subscriptionUpdatePayment}');
      print('Request data: ${{
        'payment_method': paymentMethodId,
      }}');
      
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiConstants.subscriptionUpdatePayment,
        data: {'payment_method': paymentMethodId},
        fromJson: (json) {
          print('Received subscription updatePaymentMethod response: $json');
          // Handle both Map and generic successful responses
          if (json is Map<String, dynamic>) {
            return json;
          } else {
            // Return a generic success response if the API doesn't return structured data
            return {'success': true, 'message': 'Payment method updated successfully'};
          }
        },
      );

      print('Subscription updatePaymentMethod API response - success: ${response.success}, message: ${response.message}');
      print('Full response data: ${response.data}');
      
      if (response.success) {
        print('=== ENDING SubscriptionService.updatePaymentMethod - SUCCESS ===');
        return response.data ?? {'success': true, 'message': 'Payment method updated successfully'};
      } else {
        print('=== ENDING SubscriptionService.updatePaymentMethod - FAILURE ===');
        throw response.message;
      }
    } catch (e, stackTrace) {
      print('SubscriptionService.updatePaymentMethod error: $e');
      print('Stack trace: $stackTrace');
      print('Error type: ${e.runtimeType}');
      print('=== ENDING SubscriptionService.updatePaymentMethod - ERROR ===');
      rethrow;
    }
  }
}