import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/core/services/api_service.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../services/subscription_service.dart';
import '../models/plan_model.dart';
import '../../profile/controllers/payment_controller.dart';

class SubscriptionController extends GetxController {
  final SubscriptionService _subscriptionService = SubscriptionService();
  late final PaymentController _paymentController; // Will be initialized in onInit
  final ApiService _apiService =ApiService.instance;
  // Observable variables
  final isLoading = false.obs;
  final plans = <Plan>[].obs;
  final selectedPlan = Rxn<Plan>();
  final currentSubscription = Rxn<Map<String, dynamic>>();

  @override
  void onInit() {
    super.onInit();
    // Initialize payment controller safely
    _paymentController = Get.find<PaymentController>() ?? Get.put(PaymentController());
    loadPlans();
    loadCurrentSubscription();
  }

  /// Load all subscription plans
  Future<void> loadPlans() async {
    try {
      isLoading.value = true;
      final result = await _subscriptionService.getPlans();
      plans.value = result;
      
      // Set the first premium plan as selected by default
      final premiumPlans = result.where((plan) => plan.type == 'premium').toList();
      if (premiumPlans.isNotEmpty) {
        selectedPlan.value = premiumPlans.first;
      } else if (result.isNotEmpty) {
        selectedPlan.value = result.first;
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load subscription plans: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Load user's current subscription
  Future<void> loadCurrentSubscription() async {
    try {
      isLoading.value = true;
      final result = await _subscriptionService.getCurrentSubscription();
      currentSubscription.value = result;
    } catch (e) {
      print('Failed to load current subscription: ${e.toString()}');
      // Don't show error to user as they might not have a subscription yet
    } finally {
      isLoading.value = false;
    }
  }

  /// Select a plan
  void selectPlan(Plan plan) {
    selectedPlan.value = plan;
  }

  /// Subscribe to selected plan - with payment method check
  Future<bool> subscribeToPlan() async {
    // First check if user has a payment method

    if (!_paymentController.hasPaymentMethods) {
      // Show dialog to add payment method
      addPaymentRequiredDialog();
      return false;
    }
    final latestPaymentMethodResponse = await _apiService.get<Map<String, dynamic>>(
      ApiConstants.subscriptionLatestPaymentMethod,
      fromJson: (json) {
        if (json is Map<String, dynamic>) {
          return json;
        } else {
          throw Exception('Invalid response format');
        }
      },
    );

    if (latestPaymentMethodResponse.success && latestPaymentMethodResponse.data != null) {
      print('Successfully retrieved latest payment method: ${latestPaymentMethodResponse.data!["id"]}');
      // The backend has already attached the payment method to the user
    } else {
      print('Failed to retrieve latest payment method: ${latestPaymentMethodResponse.message}');
      // Fallback to delays and retries
      // Increased delay to ensure the payment method is processed by Stripe
      print('Waiting for payment method to be processed by Stripe...');
      await Future.delayed(Duration(seconds: 5)); // Increased from 3 to 5 seconds
    }

    // Step 4: Refresh payment methods to get the newly added one
    print('Payment method added successfully, refreshing list');
    // Proceed with subscription if payment method exists
    if(_paymentController.selectedPaymentMethod.value==null){
      return false;
    }else{
      return _processSubscription(latestPaymentMethodResponse.data!["id"]);

    }
  }
  Future<bool> swapSubscriptionPlan() async {
    // First check if user has a payment method
    if (!_paymentController.hasPaymentMethods) {
      // Show dialog to add payment method
      addPaymentRequiredDialog();
      return false;
    }

    // Proceed with subscription if payment method exists
    if(_paymentController.selectedPaymentMethod.value==null){
      return false;
    }else{
      return _processOfSwapSubscription(
          // _paymentController.selectedPaymentMethod.value!.id.toString()
      );

    }
  }

  /// Process the actual subscription
  Future<bool> _processSubscription(String paymentMethodId) async {
    print("what selected payment method id i get here"+_paymentController.selectedPaymentMethod.value!.id.toString());
    try {
      if (selectedPlan.value == null) {
        Get.snackbar(
          'Error',
          'Please select a plan',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return false;
      }

      isLoading.value = true;
      await _subscriptionService.subscribeToPlan(selectedPlan.value!.id.toString(),paymentMethodId);
      
      Get.snackbar(
        'Success',
        'Successfully subscribed to ${selectedPlan.value!.name}',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      
      // Reload current subscription after subscribing
      await loadCurrentSubscription();
      
      return true;
    } catch (e,s) {
      // Get.snackbar(
      //   'Error',
      //   'Failed to subscribe: ${e.toString()}',
      //   backgroundColor: Colors.red,
      //   colorText: Colors.white,
      // );
      print("errrrrrror${e}");
      print("errrrrrror${s}");
      return false;
    } finally {
      isLoading.value = false;
    }
  }
  Future<bool> _processOfSwapSubscription(
      // String paymentMethodId
      ) async {
    try {
      if (selectedPlan.value == null) {
        Get.snackbar(
          'Error',
          'Please select a plan',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return false;
      }

      isLoading.value = true;
   final value=   await _subscriptionService.swapSubscriptionPlan(selectedPlan.value!.id.toString());

   if(value["success"]==true){
     Get.snackbar(
       'Success',
       'Successfully subscribed to ${selectedPlan.value!.name}',
       backgroundColor: Colors.green,
       colorText: Colors.white,
     );

     // Reload current subscription after subscribing
     await loadCurrentSubscription();

     return true;
   }else{

     return false;

   }

    } catch (e,s) {
      // Get.snackbar(
      //   'Error',
      //   'Failed to subscribe: ${e.toString()}',
      //   backgroundColor: Colors.red,
      //   colorText: Colors.white,
      // );
      print(e);
      print(s);
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Cancel current subscription
  Future<bool> cancelSubscription() async {
    try {
      isLoading.value = true;

      final value =await _subscriptionService.cancelSubscription();
      if(value["status"]==false){
        Get.snackbar(
          'Error', value["message"].toString(),
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        return false;
      }else{
        Get.snackbar(
          'Success', value["message"].toString(),
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        if(value["message"].toString().contains("Subscription will be canceled at the end of the billing period")){
          return false;
        }else{
          await loadCurrentSubscription();
          return true;
        }

      }

      
      // Reload current subscription after cancelling

    } catch (e,s) {
      // Get.snackbar(
      //   'Error',
      //   'Failed to cancel subscription: ${e.toString()}',
      //   backgroundColor: Colors.red,
      //   colorText: Colors.white,
      // );
      print(e);
      print(s);
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Resume cancelled subscription
  Future<bool> resumeSubscription() async {
    try {
      isLoading.value = true;
      await _subscriptionService.resumeSubscription();
      
      Get.snackbar(
        'Success',
        'Subscription resumed successfully',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      
      // Reload current subscription after resuming
      await loadCurrentSubscription();
      
      return true;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to resume subscription: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Update payment method for subscription
  Future<bool> updatePaymentMethod(String paymentMethodId) async {
    try {
      isLoading.value = true;
      print('Calling updatePaymentMethod service with paymentMethodId: $paymentMethodId');
      await _subscriptionService.updatePaymentMethod(paymentMethodId);
      
      // Refresh payment methods to reflect the change
      print('Refreshing payment methods after updating payment method');
      await _paymentController.loadPaymentMethods();
      
      Get.snackbar(
        'Success',
        'Payment method updated successfully',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      
      return true;
    } catch (e) {
      print('Error updating payment method: $e');
      Get.snackbar(
        'Error',
        'Failed to update payment method: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  void addPaymentRequiredDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon or Illustration
              Icon(Icons.credit_card, size: 60, color: AppColors.iconColor),

              const SizedBox(height: 16),

              // Title
              Text(
                'Payment Method Required',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 12),

              // Message
              Text(
                'Please add a payment method before subscribing to a plan.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),

              const SizedBox(height: 24),

              // Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Cancel Button
                  TextButton(
                    onPressed: () => Get.back(),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.grey[700],
                    ),
                    child: const Text('Cancel'),
                  ),

                  // Confirm Button
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                        Get.toNamed(AppRoutes.paymentMethods);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.buttonColor,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'Add Payment Method',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white,),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

  }
}