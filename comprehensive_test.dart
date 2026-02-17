import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() async {
  print('Comprehensive Test for Subscription Update Payment API');
  print('=====================================================');
  
  // Test 1: Check if the endpoint exists and is accessible
  await testEndpointAccessibility();
  
  // Test 2: Check what happens with invalid data
  await testInvalidData();
  
  // Test 3: Check what happens with missing authentication
  await testMissingAuth();
}

Future<void> testEndpointAccessibility() async {
  print('\n--- Test 1: Endpoint Accessibility ---');
  
  final url = 'https://fitw.devdioxide.com/api/v1/subscription/update-payment';
  
  try {
    final response = await http.post(
      Uri.parse(url),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );
    
    print('Response status: ${response.statusCode}');
    print('Expected: 401 (Unauthorized) or 422 (Validation Error)');
    
    if (response.statusCode == 401) {
      print('✅ Endpoint exists and correctly requires authentication');
    } else if (response.statusCode == 422) {
      print('✅ Endpoint exists and validates input');
      print('Response body: ${response.body}');
    } else {
      print('⚠️  Unexpected response status: ${response.statusCode}');
    }
  } catch (e) {
    print('❌ Exception occurred: $e');
  }
}

Future<void> testInvalidData() async {
  print('\n--- Test 2: Invalid Data Handling ---');
  
  final url = 'https://fitw.devdioxide.com/api/v1/subscription/update-payment';
  
  // Send invalid data
  final invalidData = {
    'payment_method': '' // Empty payment method
  };
  
  try {
    final response = await http.post(
      Uri.parse(url),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer invalid_token',
      },
      body: jsonEncode(invalidData),
    );
    
    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');
    
    if (response.statusCode == 422) {
      print('✅ Correctly handles validation errors');
    } else {
      print('⚠️  Unexpected response for invalid data');
    }
  } catch (e) {
    print('❌ Exception occurred: $e');
  }
}

Future<void> testMissingAuth() async {
  print('\n--- Test 3: Missing Authentication ---');
  
  final url = 'https://fitw.devdioxide.com/api/v1/subscription/update-payment';
  
  final validData = {
    'payment_method': 'pm_valid_id'
  };
  
  try {
    final response = await http.post(
      Uri.parse(url),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        // No Authorization header
      },
      body: jsonEncode(validData),
    );
    
    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');
    
    if (response.statusCode == 401) {
      print('✅ Correctly requires authentication');
    } else {
      print('⚠️  Unexpected response for missing auth');
    }
  } catch (e) {
    print('❌ Exception occurred: $e');
  }
}