import 'package:flutter/material.dart';
import 'core/services/api_service.dart';
import 'core/constants/api_constants.dart';
import 'services/storage_service.dart';

class TestAuthScreen extends StatefulWidget {
  @override
  _TestAuthScreenState createState() => _TestAuthScreenState();
}

class _TestAuthScreenState extends State<TestAuthScreen> {
  String _result = '';
  bool _isLoading = false;

  Future<void> testAuth() async {
    setState(() {
      _isLoading = true;
      _result = 'Testing authentication...\n';
    });

    try {
      // Check if we have an auth token
      final token = StorageService.instance.getAuthToken();
      setState(() {
        _result += 'Auth token exists: ${token != null}\n';
        if (token != null) {
          _result += 'Token length: ${token.length}\n';
          _result += 'Token preview: ${token.substring(0, token.length > 20 ? 20 : token.length)}...\n';
        }
      });

      // Test a simple authenticated API call
      final apiService = ApiService.instance;
      setState(() {
        _result += '\nMaking test API call to user endpoint...\n';
      });

      try {
        final response = await apiService.get<Map<String, dynamic>>(
          ApiConstants.user,
          fromJson: (json) {
            return json as Map<String, dynamic>;
          },
        );

        setState(() {
          _result += 'User API Response:\n';
          _result += 'Success: ${response.success}\n';
          _result += 'Message: ${response.message}\n';
          if (response.data != null) {
            _result += 'Data keys: ${response.data!.keys}\n';
          }
        });
      } catch (e) {
        setState(() {
          _result += 'User API Error: $e\n';
        });
      }

      // Test payment methods API
      setState(() {
        _result += '\nMaking test API call to payment methods endpoint...\n';
      });

      try {
        final response = await apiService.get<List<dynamic>>(
          ApiConstants.profilePaymentMethods,
          fromJson: (json) {
            return json as List<dynamic>;
          },
        );

        setState(() {
          _result += 'Payment Methods API Response:\n';
          _result += 'Success: ${response.success}\n';
          _result += 'Message: ${response.message}\n';
          if (response.data != null) {
            _result += 'Data length: ${response.data!.length}\n';
            if (response.data!.isNotEmpty) {
              _result += 'First item: ${response.data!.first}\n';
            }
          }
        });
      } catch (e) {
        setState(() {
          _result += 'Payment Methods API Error: $e\n';
        });
      }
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
        title: Text('Test Authentication'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ElevatedButton(
              onPressed: _isLoading ? null : testAuth,
              child: _isLoading
                  ? CircularProgressIndicator()
                  : Text('Test Authentication'),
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