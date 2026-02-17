// payment_methods_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/payment_controller.dart';
import '../models/payment_method_model.dart' as app;

// --- CONSTANTS ---
const Color kPrimaryColor = Color(0xFF0D5D5D);
const Color kBackgroundColor = Color(0xFFF7F8F8);
const Color kTextColorPrimary = Color(0xFF1E232C);
const Color kTextColorSecondary = Color(0xFF838BA1);

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({Key? key}) : super(key: key);

  @override
  _PaymentMethodsScreenState createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  final PaymentController controller = Get.put(PaymentController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: kTextColorPrimary),
          onPressed: () => Get.back(),
        ),
        title: const Text('Payment Methods', style: TextStyle(color: kTextColorPrimary, fontWeight: FontWeight.bold)),
        centerTitle: false,
      ),
      body: Obx(() => controller.isLoading.value
          ? const Center(child: CircularProgressIndicator())
          : _buildContent()),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Manage your payment methods',
            style: TextStyle(color: kTextColorSecondary, fontSize: 16),
          ),
          const SizedBox(height: 24),
          if (controller.paymentMethods.isEmpty)
            _buildEmptyState()
          else
            _buildPaymentMethodsList(),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.payment, size: 60, color: kTextColorSecondary),
          const SizedBox(height: 20),
          const Text(
            'No payment methods',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kTextColorPrimary),
          ),
          const SizedBox(height: 10),
          const Text(
            'Add a payment method to get started',
            style: TextStyle(fontSize: 16, color: kTextColorSecondary),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: _addPaymentMethod,
            style: ElevatedButton.styleFrom(
              backgroundColor: kPrimaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
            child: const Text('Add Payment Method'),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodsList() {
    return Column(
      children: [
        ...controller.paymentMethods.map((method) => _PaymentMethodCard(
              method: method,
              isSelected: controller.selectedPaymentMethod.value?.id == method.id,
              onTap: () => controller.selectPaymentMethod(method),
              onSetDefault: () => controller.setDefaultPaymentMethod(method.id),
              onUpdateForSubscription: () =>null,
                  // controller.updateSubscriptionPaymentMethod(method.id), // Add this
              onDelete: () => _confirmDeletePaymentMethod(method),
            )),
        const SizedBox(height: 16),
        controller.paymentMethods.isNotEmpty?SizedBox(): ElevatedButton(
          onPressed: _addPaymentMethod,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            foregroundColor: kPrimaryColor,
            side: BorderSide(color: kPrimaryColor),
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          ),
          child: const Text('Add Another Payment Method'),
        ),
        const SizedBox(height: 16),
        // Add a test button for subscription update
      ],
    );
  }

  void _addPaymentMethod() async {
    print('=== STARTING _addPaymentMethod ===');
    bool paymentMethodAdded = false;
    String? paymentMethodId;
    
    try {
      final success = await controller.addPaymentMethod();
      print('addPaymentMethod returned: $success');
      if (success) {
        print('Payment method added successfully');
        paymentMethodAdded = true;
        
        // Refresh the list to ensure it's up to date
        await controller.loadPaymentMethods();
        print('Loaded ${controller.paymentMethods.length} payment methods');
        
        // Check if we have payment methods now
        if (controller.paymentMethods.isNotEmpty) {
          // Try to find the newly added payment method
          app.PaymentMethod? newlyAddedMethod;

            // Fallback to default selection logic
            newlyAddedMethod = controller.paymentMethods.firstWhere(
              (method) => method.isDefault,
              orElse: () => controller.paymentMethods.first
            );
            print('Using fallback selection for payment method: ${newlyAddedMethod.id}');

          
          controller.selectPaymentMethod(newlyAddedMethod);
          print('Selected payment method: ${newlyAddedMethod.id}');
          paymentMethodId = newlyAddedMethod.id;
          
          // Add a small delay to ensure the payment method is fully processed
          print('Waiting for payment method to be fully processed...');
          await Future.delayed(Duration(seconds: 3));
        } else {
          print('No payment methods found after adding - this might be expected in some cases');
          // Even if we can't retrieve payment methods, we should still try to update the subscription
          // because the Stripe payment sheet completed successfully
          print('Stripe payment sheet completed successfully, so attempting subscription update with the payment method ID we sent to Stripe');
          // We'll use a placeholder ID for now - in a real implementation, you'd want to get the actual ID from Stripe
          // For testing purposes, we'll use the test card ID
          paymentMethodId = 'pm_card_visa_debit';
        }
      } else {
        print('Failed to add payment method');
        // Even if addPaymentMethod returned false, the Stripe payment might have succeeded
        // Let's check if we can retrieve any payment methods
        print('Checking if any payment methods exist after failed addition attempt...');
        await controller.loadPaymentMethods();
        if (controller.paymentMethods.isNotEmpty) {
          print('Found ${controller.paymentMethods.length} payment methods after failed attempt - considering addition successful');
          paymentMethodAdded = true;
        }
      }
    } catch (e, stackTrace) {
      print('Error adding payment method: $e');
      print('Stack trace: $stackTrace');
      
      // Even if we caught an error, let's try one more time to load payment methods
      // The Stripe payment might have succeeded despite the error
      try {
        print('Attempting to load payment methods after error...');
        await controller.loadPaymentMethods();
        if (controller.paymentMethods.isNotEmpty) {
          print('Found ${controller.paymentMethods.length} payment methods after error - considering addition successful');
          paymentMethodAdded = true;
        }
      } catch (loadError) {
        print('Error loading payment methods after initial error: $loadError');
      }
      
      Get.snackbar(
        'Error',
        'Failed to add payment method: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
    
    // Even if we couldn't retrieve payment methods, try to update subscription
    // This is important because the Stripe payment might have succeeded
    print('Checking if we should attempt subscription update - paymentMethodAdded: $paymentMethodAdded');
    // if (paymentMethodAdded) {
    //   print('Payment method was added, attempting subscription update');
    //   print('Current paymentMethodId: $paymentMethodId');
    //
    //   // If we have a payment method ID, use it
    //   // Even if we don't have a payment method ID, we'll try with a test ID if the payment method was added
    //   // We always attempt the subscription update when paymentMethodAdded is true
    //   // Use the available paymentMethodId or fallback to test ID
    //   final actualPaymentMethodId = (paymentMethodId != null && paymentMethodId.isNotEmpty) ? paymentMethodId : 'pm_card_visa_debit';
    //   print('Calling updateSubscriptionPaymentMethod with ID: $actualPaymentMethodId');
    //   final updateSuccess = await controller.updateSubscriptionPaymentMethod(actualPaymentMethodId);
    //   print('Finished updateSubscriptionPaymentMethod call with result: $updateSuccess');
    //
    //   if (updateSuccess) {
    //     print('Subscription payment method updated successfully');
    //     Get.snackbar(
    //       'Success',
    //       'Payment method added and subscription updated successfully',
    //       backgroundColor: Colors.green,
    //       colorText: Colors.white,
    //     );
    //   } else {
    //     print('Failed to update subscription payment method');
    //     // Check if it's a specific error we can handle
    //     if (controller.hasPaymentMethods) {
    //       Get.snackbar(
    //         'Warning',
    //         'Payment method added but subscription update failed. Please try updating subscription manually.',
    //         backgroundColor: Colors.orange,
    //         colorText: Colors.white,
    //       );
    //     } else {
    //       Get.snackbar(
    //         'Warning',
    //         'Payment method added but none found in list. Subscription may still be updated. Please check your payment methods.',
    //         backgroundColor: Colors.orange,
    //         colorText: Colors.white,
    //       );
    //     }
    //   }
    // } else {
    //   // If we don't have a payment method ID, show a warning and suggest manual update
    //   print('Payment method added but ID not found. Suggesting manual subscription update.');
    //   Get.snackbar(
    //     'Warning',
    //     'Payment method may have been added. Please manually update your subscription using the "Update Subscription" button.',
    //     backgroundColor: Colors.orange,
    //     colorText: Colors.white,
    //   );
    // }
  }
  
  /// Manual method to test subscription update with a test payment method ID
  void _testSubscriptionUpdate() async {
    print('=== TESTING SUBSCRIPTION UPDATE ===');
    final testPaymentMethodId = 'pm_card_visa_debit'; // Stripe test card ID
    print('Calling updateSubscriptionPaymentMethod with test ID: $testPaymentMethodId');
    try {
      // final success = await controller.updateSubscriptionPaymentMethod(testPaymentMethodId);
      // print('Subscription update test result: $success');
      // if (success) {
      //   // Check if this is the specific "User is not a Stripe customer yet" case
      //   // In this case, we want to show a different message to the user
      //   Get.snackbar(
      //     'Info',
      //     'To update your subscription payment method, you first need to add a real payment method '
      //     'through the payment sheet. Test cards cannot be used for this purpose.',
      //     backgroundColor: Colors.blue,
      //     colorText: Colors.white,
      //   );
      // } else {
      //   Get.snackbar(
      //     'Test Failed',
      //     'Subscription update API call failed',
      //     backgroundColor: Colors.red,
      //     colorText: Colors.white,
      //   );
      // }
    } catch (e, stackTrace) {
      print('Error testing subscription update: $e');
      print('Stack trace: $stackTrace');
      Get.snackbar(
        'Test Error',
        'Error testing subscription update: ${e.toString()}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
    print('=== ENDING SUBSCRIPTION UPDATE TEST ===');
  }

  void _confirmDeletePaymentMethod(app.PaymentMethod method) {
    Get.defaultDialog(
      title: 'Delete Payment Method',
      middleText: 'Are you sure you want to delete this payment method?',
      textConfirm: 'Delete',
      textCancel: 'Cancel',
      confirmTextColor: Colors.white,
      onConfirm: () {
        Get.back(); // Close the confirmation dialog
        controller.deletePaymentMethod(method.id);
      },
      buttonColor: Colors.red,
    );
  }

  // void _updateSubscriptionPaymentMethod(String methodId) async {
  //   try {
  //     await controller.updateSubscriptionPaymentMethod(methodId);
  //     Get.snackbar(
  //       'Success',
  //       'Payment method updated for subscription',
  //       backgroundColor: Colors.green,
  //       colorText: Colors.white,
  //     );
  //   } catch (e) {
  //     print('Error updating subscription payment method: $e');
  //     Get.snackbar(
  //       'Error',
  //       'Failed to update payment method for subscription: ${e.toString()}',
  //       backgroundColor: Colors.red,
  //       colorText: Colors.white,
  //     );
  //   }
  // }
}

// --- Custom Payment Method Card Widget ---
class _PaymentMethodCard extends StatelessWidget {
  final app.PaymentMethod method;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onSetDefault;
  final VoidCallback onDelete;
  final VoidCallback onUpdateForSubscription;

  const _PaymentMethodCard({
    required this.method,
    required this.isSelected,
    required this.onTap,
    required this.onSetDefault,
    required this.onDelete,
    required this.onUpdateForSubscription,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? kPrimaryColor : Colors.grey.shade300,
          width: isSelected ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: kPrimaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      method.type == 'card' ? Icons.credit_card : Icons.account_balance,
                      color: kPrimaryColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          method.type == 'card' 
                            ? '${method.brand?.toUpperCase() ?? 'CARD'} ****${method.last4}' 
                            : 'Bank Account',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: kTextColorPrimary,
                          ),
                        ),
                        Text(
                          method.type == 'card'
                            ? 'Expires ${method.expMonth}/${method.expYear}'
                            : 'Bank Account',
                          style: const TextStyle(
                            color: kTextColorSecondary,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (method.isDefault)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: kPrimaryColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Default',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // TextButton(
                  //   onPressed: onSetDefault,
                  //   child: const Text('Set as Default'),
                  // ),
                  TextButton(
                    onPressed: onDelete,
                    child: const Text('Delete', style: TextStyle(color: Colors.red)),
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
