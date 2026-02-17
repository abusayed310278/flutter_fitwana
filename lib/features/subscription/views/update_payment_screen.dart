import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/subscription_controller.dart';

class UpdatePaymentScreen extends StatefulWidget {
  final String paymentMethodId;
  
  const UpdatePaymentScreen({Key? key, required this.paymentMethodId}) : super(key: key);

  @override
  _UpdatePaymentScreenState createState() => _UpdatePaymentScreenState();
}

class _UpdatePaymentScreenState extends State<UpdatePaymentScreen> {
  final SubscriptionController subscriptionController = Get.find<SubscriptionController>();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Update Payment Method'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.credit_card,
              size: 80,
              color: Colors.blue,
            ),
            const SizedBox(height: 20),
            const Text(
              'Update Payment Method',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Are you sure you want to set this payment method as default?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),
            Obx(() => ElevatedButton(
              onPressed: subscriptionController.isLoading.value 
                ? null 
                : () => _updatePaymentMethod(),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: subscriptionController.isLoading.value
                ? const CircularProgressIndicator(color: Colors.white)
                : const Text(
                    'Set as Default',
                    style: TextStyle(fontSize: 18),
                  ),
            )),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: () => Get.back(),
              child: const Text(
                'Cancel',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  void _updatePaymentMethod() async {
    final success = await subscriptionController.updatePaymentMethod(widget.paymentMethodId);
    if (success) {
      // Go back to the previous screen
      Get.back(result: true);
    }
  }
}