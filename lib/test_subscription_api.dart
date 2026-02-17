import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'features/profile/services/payment_service.dart';
import 'features/subscription/services/subscription_service.dart';
import 'core/constants/api_constants.dart';
import 'core/services/api_service.dart';

class TestSubscriptionApi extends StatefulWidget {
  @override
  _TestSubscriptionApiState createState() => _TestSubscriptionApiState();
}

class _TestSubscriptionApiState extends State<TestSubscriptionApi> {
  final SubscriptionService _subscriptionService = SubscriptionService();
  final ApiService _apiService = ApiService.instance;
  String _result = '';
  bool _isLoading = false;

  // Test with a sample payment method ID (Stripe test card)
  Future<void> testUpdatePaymentMethod() async {
    setState(() {
      _isLoading = true;
      _result = 'Testing API call...\n';
    });

    try {
      // First, let's check if we can make a direct API call
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiConstants.subscriptionUpdatePayment,
        data: {
          'payment_method': 'pm_card_visa' // Stripe test card identifier
        },
        fromJson: (json) {
          if (json is Map<String, dynamic>) {
            return json;
          } else {
            return {'success': true, 'message': 'Success'};
          }
        },
      );

      setState(() {
        _result += 'API Response:\n';
        _result += 'Success: ${response.success}\n';
        _result += 'Message: ${response.message}\n';
        _result += 'Data: ${response.data}\n';
      });
    } catch (e, stackTrace) {
      setState(() {
        _result += 'Error: $e\n';
        _result += 'Stack trace: $stackTrace\n';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Test Subscription API'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'API Endpoint: ${ApiConstants.baseUrl}${ApiConstants.subscriptionUpdatePayment}',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text('Method: POST'),
            SizedBox(height: 20),
            Text('Request Body:'),
            Text('{"payment_method": "pm_card_visa"}'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isLoading ? null : testUpdatePaymentMethod,
              child: _isLoading
                  ? CircularProgressIndicator()
                  : Text('Test API with Stripe Test Card'),
            ),
            SizedBox(height: 20),
            Text('Result:'),
            Expanded(
              child: SingleChildScrollView(
                child: Text(_result),
              ),
            ),
          ],
        ),
      ),
    );
  }
}