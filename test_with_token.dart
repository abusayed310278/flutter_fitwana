import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() async {
  print('Testing Subscription Update Payment API with Bearer Token');
  print('========================================================');
  
  // API endpoint
  final url = 'https://fitw.devdioxide.com/api/v1/subscription/update-payment';
  
  // Provided access token
  final accessToken = 'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIwMTk5MjYxNS1hYWFlLTcxOWYtYTkyZS1lYWZjZjhiNTEwMmEiLCJqdGkiOiJlOGFmNWYyOWVhZWZlMDg2M2MyNGRkZjFhMjYwYmViNzczYTU5YTQzZmJkYzgwNjA0MGUzMDY3NmNiN2YwYzJiOWNlZTE4NzlkYzQ1NjZmZCIsImlhdCI6MTc1Nzk1OTc5NS4xMTI4ODgsIm5iZiI6MTc1Nzk1OTc5NS4xMTI4OSwiZXhwIjoxNzczNTk4MTk1LjEwNzUzOCwic3ViIjoiMTkiLCJzY29wZXMiOltdfQ.togOSwwwbgDs_lmAGV4vhbYlq5cbXtjJEx8Ia7JErGIJ30pCY3dbQ0nGIwH0g6nJMnfpj1P_3RA9yaK47UnWLj6g5qSSTbwdJhX-pmLl_OXuDuPZYpKu6ftdTLHDGRk8cobXRd3KqfN89jM-FU5h_BC58k4K49651d9wnCBRGZkM8wzUhzyakLaDvecQ7O9MXGW1c9M6yRdbmwazwF_IDJwoJ57JbWHKYV0ZIDEJi0JTExmb_FoPhdckJ6HXBJnc1mL-JNmSUQLfzxghaWoEUucK6JYQYIHFpCd1Byha8uLMeAGFE_L3VTU6y6CD4BsSOf9zuZGVOdvCJI4pT2CYzZtircbRp0zuCwPJJnI2qHylltRqJujM7Mgj2ZTVmoTlaT9zi4RoqcFqPEP3_2rVAGJFwTxlqFp_wT9rcvMcJ7GZflEj2pU1g5Db5D7T45OmaQQ39zGGqdziJSuFGUhpKfjiTF5QGMf_9ij4T51riC7EUC4k3mmq8jBpDkqqZOw9uJyyVKkv_fJeWfMMbOmvtQgJE0tgUUrcmvVmD5WtyTqYrpKgxMl3hV6AHgGGeTR8fDfALiA9am-7wsEdQYmWMzjAfbr4D3-lAZFXZQQnc8kJszywxdcm4fH3pJWFd2J82eq7nEJZOJNCh23Kn8dSauzpowDP84Blz4OPRDAbcNU';
  
  // Test with a sample payment method ID (this would normally come from Stripe)
  final data = {
    'payment_method': 'pm_card_visa_debit' // This is a placeholder - in real usage, this would be a real Stripe PM ID
  };
  
  try {
    print('Making POST request to: $url');
    print('Using Bearer Token for authentication');
    print('Request data: $data');
    
    final response = await http.post(
      Uri.parse(url),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $accessToken',
      },
      body: jsonEncode(data),
    );
    
    print('\n--- Response ---');
    print('Status Code: ${response.statusCode}');
    print('Headers: ${response.headers}');
    print('Body: ${response.body}');
    
    // Parse response
    if (response.statusCode == 200) {
      print('\n✅ SUCCESS: API call completed successfully');
      try {
        final responseData = jsonDecode(response.body);
        print('Response Data: $responseData');
      } catch (e) {
        print('Could not parse response JSON: $e');
      }
    } else if (response.statusCode == 401) {
      print('\n❌ AUTHENTICATION FAILED: Token may be invalid or expired');
    } else if (response.statusCode == 422) {
      print('\n⚠️  VALIDATION ERROR: Check request data format');
      try {
        final errorData = jsonDecode(response.body);
        print('Error Details: $errorData');
      } catch (e) {
        print('Could not parse error JSON: $e');
      }
    } else if (response.statusCode >= 500) {
      print('\n❌ SERVER ERROR: Backend issue');
    } else {
      print('\n⚠️  UNEXPECTED RESPONSE: Status ${response.statusCode}');
      try {
        final errorData = jsonDecode(response.body);
        print('Error Details: $errorData');
      } catch (e) {
        print('Could not parse response JSON: $e');
      }
    }
  } catch (e) {
    print('\n❌ EXCEPTION: $e');
  }
  
  print('\n--- Test Completed ---');
}