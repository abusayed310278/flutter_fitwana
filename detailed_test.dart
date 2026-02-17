import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() async {
  print('Detailed Test for Subscription Update Payment API');
  print('================================================');
  
  // API endpoint
  final url = 'https://fitw.devdioxide.com/api/v1/subscription/update-payment';
  
  // Provided access token
  final accessToken = 'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIwMTk5MjYxNS1hYWFlLTcxOWYtYTkyZS1lYWZjZjhiNTEwMmEiLCJqdGkiOiJlOGFmNWYyOWVhZWZlMDg2M2MyNGRkZjFhMjYwYmViNzczYTU5YTQzZmJkYzgwNjA0MGUzMDY3NmNiN2YwYzJiOWNlZTE4NzlkYzQ1NjZmZCIsImlhdCI6MTc1Nzk1OTc5NS4xMTI4ODgsIm5iZiI6MTc1Nzk1OTc5NS4xMTI4OSwiZXhwIjoxNzczNTk4MTk1LjEwNzUzOCwic3ViIjoiMTkiLCJzY29wZXMiOltdfQ.togOSwwwbgDs_lmAGV4vhbYlq5cbXtjJEx8Ia7JErGIJ30pCY3dbQ0nGIwH0g6nJMnfpj1P_3RA9yaK47UnWLj6g5qSSTbwdJhX-pmLl_OXuDuPZYpKu6ftdTLHDGRk8cobXRd3KqfN89jM-FU5h_BC58k4K49651d9wnCBRGZkM8wzUhzyakLaDvecQ7O9MXGW1c9M6yRdbmwazwF_IDJwoJ57JbWHKYV0ZIDEJi0JTExmb_FoPhdckJ6HXBJnc1mL-JNmSUQLfzxghaWoEUucK6JYQYIHFpCd1Byha8uLMeAGFE_L3VTU6y6CD4BsSOf9zuZGVOdvCJI4pT2CYzZtircbRp0zuCwPJJnI2qHylltRqJujM7Mgj2ZTVmoTlaT9zi4RoqcFqPEP3_2rVAGJFwTxlqFp_wT9rcvMcJ7GZflEj2pU1g5Db5D7T45OmaQQ39zGGqdziJSuFGUhpKfjiTF5QGMf_9ij4T51riC7EUC4k3mmq8jBpDkqqZOw9uJyyVKkv_fJeWfMMbOmvtQgJE0tgUUrcmvVmD5WtyTqYrpKgxMl3hV6AHgGGeTR8fDfALiA9am-7wsEdQYmWMzjAfbr4D3-lAZFXZQQnc8kJszywxdcm4fH3pJWFd2J82eq7nEJZOJNCh23Kn8dSauzpowDP84Blz4OPRDAbcNU';
  
  // Test scenarios
  await testWithValidPaymentMethod(accessToken);
  await testWithInvalidPaymentMethod(accessToken);
  await testWithMissingPaymentMethod(accessToken);
}

Future<void> testWithValidPaymentMethod(String token) async {
  print('\n--- Test 1: Valid Payment Method Format ---');
  
  // Using a placeholder that follows the correct format
  final data = {
    'payment_method': 'pm_valid_payment_method_id'
  };
  
  await makeApiCall(token, data, 'Valid Payment Method');
}

Future<void> testWithInvalidPaymentMethod(String token) async {
  print('\n--- Test 2: Invalid Payment Method Format ---');
  
  final data = {
    'payment_method': 'invalid_format' // Doesn't start with 'pm_'
  };
  
  await makeApiCall(token, data, 'Invalid Payment Method Format');
}

Future<void> testWithMissingPaymentMethod(String token) async {
  print('\n--- Test 3: Missing Payment Method ---');
  
  final data = <String, dynamic>{}; // Empty map instead of empty object
  
  await makeApiCall(token, data, 'Missing Payment Method');
}

Future<void> makeApiCall(String token, Map<String, dynamic> data, String testName) async {
  final url = 'https://fitw.devdioxide.com/api/v1/subscription/update-payment';
  
  try {
    print('Test: $testName');
    print('Request data: $data');
    
    final response = await http.post(
      Uri.parse(url),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(data),
    );
    
    print('Status: ${response.statusCode}');
    
    if (response.statusCode == 200) {
      print('✅ SUCCESS');
      try {
        final responseData = jsonDecode(response.body);
        print('Response: $responseData');
      } catch (e) {
        print('Raw response: ${response.body}');
      }
    } else if (response.statusCode == 401) {
      print('❌ AUTH FAILED: Token invalid or expired');
    } else if (response.statusCode == 422) {
      print('⚠️  VALIDATION ERROR');
      try {
        final errorData = jsonDecode(response.body);
        print('Details: $errorData');
      } catch (e) {
        print('Raw error: ${response.body}');
      }
    } else if (response.statusCode == 500) {
      print('❌ SERVER ERROR');
      try {
        final errorData = jsonDecode(response.body);
        print('Details: $errorData');
        
        // Specific error handling based on message
        if (response.body.contains('User is not a Stripe customer yet')) {
          print('\n💡 SOLUTION REQUIRED:');
          print('The user needs to be registered as a Stripe customer first.');
          print('This typically happens when a user adds their first payment method.');
          print('In the app flow, this would be handled automatically.');
        }
      } catch (e) {
        print('Raw error: ${response.body}');
      }
    } else {
      print('⚠️  UNEXPECTED STATUS: ${response.statusCode}');
      print('Body: ${response.body}');
    }
  } catch (e) {
    print('❌ EXCEPTION: $e');
  }
}