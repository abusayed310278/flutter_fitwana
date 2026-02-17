import 'package:fitwnata_app/core/components/custom_snackbar_widget.dart';
import 'package:fitwnata_app/features/auth/models/after_register_model.dart';
import 'package:fitwnata_app/network/data_handling.dart';
import 'package:fitwnata_app/network/http_network_service.dart';
import 'package:get/get.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/services/api_service.dart';
import '../../../core/models/api_response.dart';
import '../../../services/storage_service.dart';
import '../models/user_model.dart';

class AuthService {
  final ApiService _apiService = ApiService.instance;
   final HttpNetworkServiceOLD _httpNetworkServiceOld = HttpNetworkServiceOLD();
   final HttpNetworkService _httpNetworkService = HttpNetworkService();
  final StorageService _storageService = StorageService.instance;

  /// Register new user
  Future<UserModel> register(RegisterRequest request) async {
    print('AuthService: Sending registration request for ${request.email}');

    try {
      // 🔹 First register the user
      final registerResponse = await _apiService.post<AfterRegisterModel>(
        ApiConstants.register,
        useFullJson: true,
        data: request.toJson(),
        fromJson: (json) {
          print('AuthService.register: Received JSON data: $json');
          if (json is Map<String, dynamic>) {
            return AfterRegisterModel.fromJson(json);
          } else {
            throw AfterRegisterModel.fromJson(json);
          }
        },
      );

      // 🔹 If registration failed, stop here
      print("1283780127301247017${registerResponse.data}");
      if (registerResponse.data==null) {
        final errorMsg =  (registerResponse.errors?.values.first.first ?? "Registration failed");
        MySnackBar(title: "Error", message: errorMsg, isError: true);
        throw Exception(errorMsg);
      } // 🔹 If registration succeeded → login to get the access token
      final loginRequest = LoginRequest(
        email: request.email,
        password: request.password,
        deviceName: request.deviceName,
      );

      final loginResponse = await _loginDirect(loginRequest);

      // 🔹 Save login data
      await _saveAuthData(loginResponse);
      return loginResponse;

    } catch (e) {
      print("AuthService.register: Exception → $e");
      rethrow; // propagate error so UI can handle it
    }
  }



  /// Login user with direct API call (not OAuth2)
  Future<UserModel> _loginDirect(LoginRequest request) async {
      // Direct login endpoint that returns access_token
    print(request.email);
    print(request.password);
    print(request.deviceName);
      final response = await _httpNetworkService.post(
        ApiConstants.baseUrl+ApiConstants.login,

        body: <String,String>{
          "email": request.email,
          "password": request.password,
          "device_name": request.deviceName,
        },
        showLoader: false,
        showSnackbarOnError: true,
        showSnackbarOnSuccess: false,
        headers: {
          'Accept': 'application/json',
        },
      );
      print("do i recieve Response${response}");
      final authResponse= UserModel.fromJson(response);

        return authResponse;

  }

  Future<UserModel> _guestLoginDirect(String deviceName) async {
    final response = await _httpNetworkService.post(
      ApiConstants.baseUrl + ApiConstants.guestLogin,
      body: <String, String>{
        "device_name": deviceName,
      },
      showLoader: false,
      showSnackbarOnError: true,
      showSnackbarOnSuccess: false,
      headers: {
        'Accept': 'application/json',
      },
    );

    return UserModel.fromJson(response);
  }

  /// Login user
  Future<UserModel> login(LoginRequest request,bool asGuest) async {
    try {
      print('AuthService: Sending login request for ${request.email}');
      final authResponse = asGuest
          ? await _guestLoginDirect(request.deviceName)
          : await _loginDirect(request);
      print('AuthService: Received login response');

      if (authResponse.data!.accessToken!.isNotEmpty) {
        print('AuthService: Login successful for ${authResponse.data!.user!.name}');
        if(asGuest==true){
          await _saveAsGuestUser(asGuest);
        }
        await _saveAuthData(authResponse);
        return authResponse;
      } else {
        print('AuthService: Login failed with message: Invalid credentials');
        return authResponse;
      }
    } catch (e) {
      print('AuthService: Login error: $e');
      rethrow;
    }
  }

  /// Social login
  Future<UserModel> socialLogin(SocialLoginRequest request) async {
    try {
      // For social login, we still use the API endpoint
      final json = await _httpNetworkService.post(
        ApiConstants.baseUrl+ApiConstants.socialLogin,
        body: request.toJson(),
        showLoader: false,
        showSnackbarOnError: true,
        showSnackbarOnSuccess: false,
        headers: {
          'Accept': 'application/json',
        },
      );
      final response = UserModel.fromJson(json);
      if (response.data!= null) {
        await _saveAuthData(response);
        return response;
      } else {
        return response;
      }
    } catch (e) {
      rethrow;
    }
  }

  /// Logout user
  Future<void> logout() async {
    try {
      // Call the regular logout endpoint
      await _apiService.post(ApiConstants.logout);
    } catch (e) {
      print('Logout API error: $e');
      // Continue with local logout even if API call fails
    } finally {
      await _clearAuthData();
    }
  }

  /// Get current user info
  Future<User> getCurrentUser() async {
    try {
      final response = await _apiService.get<User>(
        ApiConstants.user,
        fromJson: (json) {
          print('AuthService.getCurrentUser: Received JSON data: $json');
          // The json here is already the 'data' field from the API response
          if (json is Map<String, dynamic>) {
            return User.fromJson(json);
          } else {
            throw Exception('Unexpected JSON structure in user response data');
          }
        },
      );

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw response.message;
      }
    } catch (e) {
      rethrow;
    }
  }

  /// Refresh access token
  Future<String?> refreshToken() async {
    try {
      // Use the refresh token endpoint
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiConstants.refreshToken,
        data: {
          'device_name': 'Flutter App', // You might want to make this dynamic
        },
      );

      if (response.success && response.data != null) {
        final newToken = response.data!['access_token'];
        
        await _storageService.saveAuthToken(newToken);
        
        return newToken;
      } else {
        // If refresh fails, clear auth data
        await _clearAuthData();
      }
    } catch (e) {
      print('Token refresh failed: $e');
      await _clearAuthData();
    }
    return null;
  }

  /// Forgot password
  Future<Map<String,dynamic>> forgotPassword(String email) async {
    try {
      final response = await _httpNetworkServiceOld.dio.post(
        ApiConstants.forgotPassword,
        data: {'email': email},
      );

      if (response.data!=null) {
       return response.data;
      }else{
        return response.data;
      }

    } catch (e) {
      rethrow;
    }
  }

  /// Reset password
  Future<void> resetPassword({
    required String token,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      final response = await _apiService.post(
        ApiConstants.resetPassword,
        data: {
          'token': token,
          'email': email,
          'password': password,
          'password_confirmation': passwordConfirmation,
        },
      );

      if (!response.success) {
        throw response.message;
      }
    } catch (e) {
      rethrow;
    }
  }

  /// Check if user is logged in
  bool isLoggedIn() {
    return _storageService.isLoggedIn();
  }

  /// Get stored auth token
  String? getAuthToken() {
    return _storageService.getAuthToken();
  }

  /// Save authentication data to storage
  Future<void> _saveAuthData(UserModel authResponse) async {
    await _storageService.saveAuthToken(authResponse.data!.accessToken!);
    await _storageService.saveUserData(authResponse.data!.user!.toJson());
  }
  Future<void> _saveAsGuestUser(bool asGuest) async {
    await _storageService.setAsGuest(asGuest);
  }

  /// Clear authentication data from storage
  Future<void> _clearAuthData() async {
    await _storageService.clearAuthData();
  }
}
