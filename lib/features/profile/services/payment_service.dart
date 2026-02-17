import 'package:fitwnata_app/network/http_network_service.dart';

import '../../../core/constants/api_constants.dart';
import '../../../core/services/api_service.dart';
import '../../../core/models/api_response.dart';
import '../models/payment_method_model.dart';
import '../../../services/storage_service.dart';

class ProfilePaymentService {
  final ApiService _apiService = ApiService.instance;
  final HttpNetworkServiceOLD _httpNetworkService = HttpNetworkServiceOLD();

  /// Get all saved payment methods for the user
  Future<List<PaymentMethod>> getPaymentMethods() async {
    try {
      print('=== STARTING ProfilePaymentService.getPaymentMethods ===');
      print('Calling getPaymentMethods API at endpoint: ${ApiConstants.profilePaymentMethods}');
      
      // First, check if we have an auth token
      final authToken = StorageService.instance.getAuthToken();
      if (authToken == null || authToken.isEmpty) {
        print('ERROR: No auth token found. User may not be logged in.');
        return [];
      }
      print('Auth token found (first 10 chars): ${authToken.substring(0, authToken.length > 10 ? 10 : authToken.length)}...');
      
      final response = await _apiService.get<List<PaymentMethod>>(
        ApiConstants.profilePaymentMethods, // Using the new constant
        fromJson: (json) {
          print('Received payment methods response: $json');
          print('Response type: ${json.runtimeType}');
          List<PaymentMethod> paymentMethods = [];
          if (json is List) {
            print('Processing list with ${json.length} items');
            for (var item in json) {
              print('Processing item: $item');
              print('Item type: ${item.runtimeType}');
              if (item is Map<String, dynamic>) {
                try {
                  final paymentMethod = PaymentMethod.fromJson(item);
                  print('Successfully parsed payment method: ${paymentMethod.id}');
                  paymentMethods.add(paymentMethod);
                } catch (parseError) {
                  print('Error parsing payment method item: $parseError');
                  print('Item content: $item');
                }
              } else {
                print('Warning: Item in payment methods list is not a Map: $item');
              }
            }
            print('Parsed ${paymentMethods.length} payment methods');
            return paymentMethods;
          }
          else {
            print('Warning: Unexpected JSON structure in payment methods response data');
            print('JSON type: ${json.runtimeType}');
            print('JSON content: $json');
            return paymentMethods; 
          }
        },
      );

      print('API response - success: ${response.success}, message: ${response.message}');
      print('API response data: ${response.data}');
      
      if (response.success && response.data != null) {
        print('Successfully retrieved ${response.data!.length} payment methods');
        print('=== ENDING ProfilePaymentService.getPaymentMethods - SUCCESS ===');
        return response.data!;
      } else {
        print('Failed to retrieve payment methods - success: ${response.success}, message: ${response.message}');
        // Check if there's an error message we should look at
        if (response.message != null && response.message!.isNotEmpty) {
          print('Error message from API: ${response.message}');
        }
        print('=== ENDING ProfilePaymentService.getPaymentMethods - FAILURE ===');
        // Return empty list instead of throwing exception to prevent complete failure
        return [];
      }
    } catch (e, stackTrace) {
      print('=== ERROR in ProfilePaymentService.getPaymentMethods ===');
      print('ProfilePaymentService.getPaymentMethods error: $e');
      print('Stack trace: $stackTrace');
      print('Error type: ${e.runtimeType}');
      print('=== ENDING ProfilePaymentService.getPaymentMethods - ERROR ===');
      // Return empty list instead of rethrowing to prevent complete failure
      return [];
    }
  }

  /// Add a new payment method
  // Future<PaymentMethod> addPaymentMethod(Map<String, dynamic> paymentData) async {
  //   try {
  //     final response = await _apiService.post<PaymentMethod>(
  //       ApiConstants.profilePaymentMethods, // Using the new constant
  //       data: {
  //         'payment_method_id': paymentData['payment_method_id'], // Use the correct key
  //       },
  //       fromJson: (json) {
  //         if (json is Map<String, dynamic>) {
  //           return PaymentMethod.fromJson(json);
  //         } else {
  //           throw Exception('Unexpected JSON structure in add payment method response data');
  //         }
  //       },
  //     );
  //
  //     if (response.success && response.data != null) {
  //       return response.data!;
  //     } else {
  //       throw ApiException(message: response.message);
  //     }
  //   } catch (e) {
  //     print('ProfilePaymentService.addPaymentMethod error: $e');
  //     rethrow;
  //   }
  // }

  /// Set a payment method as default
  Future<bool> setDefaultPaymentMethod(String paymentMethodId) async {
    try {
      final response = await _apiService.post<Map<String, dynamic>>(
        '${ApiConstants.profilePaymentMethods}/$paymentMethodId/set-default',
        fromJson: (json) {
          if (json is Map<String, dynamic>) {
            return json;
          } else {
            throw Exception('Unexpected JSON structure in set default payment method response data');
          }
        },
      );

      if (response.success) {
        return true;
      } else {
        throw response.message;
      }
    } catch (e) {
      print('ProfilePaymentService.setDefaultPaymentMethod error: $e');
      rethrow;
    }
  }

  /// Delete a payment method
  Future<Map<String,dynamic>> deletePaymentMethod(String paymentMethodId) async {
    try {
      final response = await _httpNetworkService.dio.delete<Map<String, dynamic>>(
        '${ApiConstants.profilePaymentMethods}/$paymentMethodId',

      );

      if (response.data!=null) {
        return response.data!;
      } else {
        return response.data!;
      }
    } catch (e) {
      print('ProfilePaymentService.deletePaymentMethod error: $e');
      rethrow;
    }
  }

  /// Update payment method (set as default)
  // Future<bool> updatePaymentMethod(String paymentMethodId) async {
  //   try {
  //     print('=== STARTING ProfilePaymentService.updatePaymentMethod ===');
  //     print('Input paymentMethodId: $paymentMethodId');
  //     print('Full API URL: ${ApiConstants.baseUrl}${ApiConstants.subscriptionUpdatePayment}');
  //     print('Calling updatePaymentMethod API with paymentMethodId: $paymentMethodId');
  //     print('API endpoint: ${ApiConstants.subscriptionUpdatePayment}');
  //     print('Request data: ${{
  //       'payment_method': paymentMethodId,
  //     }}');
  //
  //     final response = await _apiService.post<Map<String, dynamic>>(
  //       ApiConstants.subscriptionUpdatePayment,
  //       data: {
  //         'payment_method': paymentMethodId,
  //       },
  //       fromJson: (json) {
  //         print('Received updatePaymentMethod response: $json');
  //         if (json is Map<String, dynamic>) {
  //           return json;
  //         } else {
  //           print('Warning: Unexpected JSON structure in update payment method response data');
  //           print('Response type: ${json.runtimeType}');
  //           print('Response content: $json');
  //           // Try to handle different response formats
  //           if (json is List && json.isNotEmpty) {
  //             print('Response is a list, taking first element');
  //             return json.first as Map<String, dynamic>;
  //           }
  //           // Return a default success response
  //           return {'success': true, 'message': 'Payment method updated successfully'};
  //         }
  //       },
  //     );
  //
  //     print('Update payment method API response - success: ${response.success}, message: ${response.message}');
  //     print('Full response data: ${response.data}');
  //
  //     if (response.success) {
  //       print('=== ENDING ProfilePaymentService.updatePaymentMethod - SUCCESS ===');
  //       return true;
  //     } else {
  //       print('=== ENDING ProfilePaymentService.updatePaymentMethod - FAILURE ===');
  //       print('API returned failure: ${response.message}');
  //       // Even if API returns failure, we might still want to consider it successful
  //       // depending on the error message
  //       if (response.message?.contains('success') ?? false) {
  //         print('Message contains "success", treating as successful');
  //         return true;
  //       }
  //       // Handle specific error cases
  //       if (response.message?.contains('User is not a Stripe customer yet') ?? false) {
  //         print('User needs to be registered as Stripe customer first');
  //         // This is a special case - the user needs to add their first payment method
  //         // to become a Stripe customer. We should handle this gracefully.
  //         // Return false but with a specific error message
  //         throw ApiException(
  //           message: 'User is not a Stripe customer yet. Please add a payment method first.',
  //           statusCode: 500,
  //         );
  //       }
  //       throw ApiException(message: response.message ?? 'Unknown error occurred');
  //     }
  //   } catch (e, stackTrace) {
  //     print('ProfilePaymentService.updatePaymentMethod error: $e');
  //     print('Stack trace: $stackTrace');
  //     print('Error type: ${e.runtimeType}');
  //
  //     // Handle specific error cases
  //     if (e.toString().contains('User is not a Stripe customer yet')) {
  //       print('User needs to be registered as Stripe customer first - treating as success');
  //       // For this specific case, we'll return true because this is expected behavior
  //       // when a user tries to update their subscription before adding their first real payment method.
  //       // The UI will inform the user that they need to add a real payment method first.
  //       return true;
  //     }
  //
  //     print('=== ENDING ProfilePaymentService.updatePaymentMethod - ERROR ===');
  //     // Return false instead of rethrowing to prevent complete failure
  //     // This is because the payment method might have been added successfully
  //     // but there was a timing issue with the subscription update
  //     return false;
  //   }
  // }
}