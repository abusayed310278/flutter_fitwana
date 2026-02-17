import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() async {
  print('Testing Subscription Update Payment API');
  
  // API endpoint
  final url = 'https://fitw.devdioxide.com/api/v1/subscription/update-payment';
  
  // Sample request data with Stripe test card
  final data = {
    'payment_method': 'pm_card_visa_debit' // Stripe test card identifier
  };
  
  try {
    print('Making POST request to: $url');
    print('Request data: $data');
    
    final response = await http.post(
      Uri.parse(url),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        // You would need to replace this with a valid auth token from your app
        'Authorization': 'Bearer YOUR_VALID_AUTH_TOKEN_HERE',
      },
      body: jsonEncode(data),
    );
    
    print('Response status: ${response.statusCode}');
    print('Response headers: ${response.headers}');
    print('Response body: ${response.body}');
    
    if (response.statusCode == 200) {
      print('✅ API call successful!');
      final responseData = jsonDecode(response.body);
      print('Response data: $responseData');
    } else if (response.statusCode == 401) {
      print('⚠️  Authentication required - please provide a valid auth token');
      print('Error: ${response.body}');
    } else if (response.statusCode == 422) {
      print('⚠️  Validation error - check request data');
      try {
        final errorData = jsonDecode(response.body);
        print('Error data: $errorData');
      } catch (e) {
        print('Error body: ${response.body}');
      }
    } else {
      print('❌ API call failed with status: ${response.statusCode}');
      try {
        final errorData = jsonDecode(response.body);
        print('Error data: $errorData');
      } catch (e) {
        print('Error body: ${response.body}');
      }
    }
  } catch (e) {
    print('Exception occurred: $e');
  }
  
  print('\nNote: To properly test this API, you need to:');
  print('1. Log in to the app to get a valid authentication token');
  print('2. Replace "YOUR_VALID_AUTH_TOKEN_HERE" with the actual token');
  print('3. Use a valid payment method ID from Stripe (not just "pm_card_visa_debit")');
}