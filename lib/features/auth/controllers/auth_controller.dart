import 'dart:io';

import 'package:fitwnata_app/core/components/custom_snackbar_widget.dart';
import 'package:fitwnata_app/core/constants/api_constants.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/dashboard/controller/main_screen_controller.dart';
import 'package:fitwnata_app/features/shop/services/cart_service.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:fitwnata_app/network/data_handling.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../../../core/models/api_response.dart';
import '../../../services/storage_service.dart';
import '../../onboarding/models/onboarding_models.dart';
import '../../onboarding/services/onboarding_service.dart';
import 'package:device_info_plus/device_info_plus.dart';


class AuthController extends GetxController {
  final AuthService _authService = AuthService();
  // final OnboardingService _onboardingService = OnboardingService();
  final StorageService _storageService = StorageService.instance;
final HttpNetworkService _httpNetworkService = HttpNetworkService();
  // Observable variables
  final isLoading = false.obs;
  final isLoggedIn = false.obs;
  final user = Rxn<User>();
  
  // Error message for UI display
  final errorMessageSignIn = ''.obs;
  final errorMessageSignUp = ''.obs;
  final errorMessageForgetPassword = ''.obs;
  final errorMessageCommon = ''.obs;

  // Text controllers for forms
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final passwordConfirmationController = TextEditingController();
  final forgotEmailController = TextEditingController();
  final otpController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmNewPasswordController = TextEditingController();

  // Password visibility
  final isPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;

  @override
  void onInit() {
    super.onInit();
    _checkAuthStatus();
  }

  /// Toggle password visibility
  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  /// Toggle confirm password visibility
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  /// Check if user is already authenticated
  void _checkAuthStatus() {
    // Use the storage service directly to check for auth token
    final token = _storageService.getAuthToken();
    isLoggedIn.value = token != null && token.isNotEmpty;
    if (isLoggedIn.value) {
      _getCurrentUser();
    }
  }

  /// Get current user info
  Future<void> _getCurrentUser() async {
    try {
      final currentUser = await _authService.getCurrentUser();
      user.value = currentUser;
    } catch (e) {
      print('Error getting current user: $e');
      // If getting user fails, clear auth data
      await logout();
    }
  }

  /// Register new user and send onboarding data
  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    bool termsAccepted = false,
  }) async {
    if (isLoading.value) return;

    String role ="customer";
    // Clear previous error message
    errorMessageSignUp.value = '';

    if (!_validateRegistration(name, email, password, passwordConfirmation, termsAccepted)) {
      return;
    }

    try {
      isLoading.value = true;

      final request = RegisterRequest(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
        deviceName: await _getDeviceName(),
        termsAccepted: termsAccepted,
      );

      print('AuthController: Sending registration request for $email');
      final authResponse = await _authService.register(request);
      print("test");
      print('AuthController: Received registration response for ${authResponse.data!.user!.name}');
      
      user.value = authResponse.data!.user;
      isLoggedIn.value = true;

      // Send onboarding data to API after successful registration
      // await _sendOnboardingData(authResponse.accessToken);
      if(user.value!.role.toString().toLowerCase().toString() == role){
        _clearForm();
        Get.offAllNamed(AppRoutes.onboarding); // Navigate to dashboard
        Get.snackbar(
          'Success',
          'Registration successful! Welcome to FitWnata',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else{
        Get.offAllNamed(AppRoutes.trainerDashboard);
      }

    } catch (e) {
      print('AuthController: Registration error: ${e}');

      _handleError(e);
    } finally {
      isLoading.value = false;
    }
  }

  /// Login user and send onboarding data
  Future<void> login({
    required String email,
    required String password,
    required bool isGuest,
  }) async {
    bool hasCompletedOnboarding=false;
    String role= "customer";
    if (isLoading.value) return;

    // Clear previous error message
    errorMessageSignIn.value = '';

    if (!isGuest && !_validateLogin(email, password)) {
      return;
    }

    try {
      isLoading.value = true;

      final request = LoginRequest(
        email: email,
        password: password,
        deviceName:await _getDeviceName(),
      );

      print('AuthController: Sending login request for $email');
      final authResponse = await _authService.login(request,isGuest);
      print('AuthController: Received login response for ${authResponse.data!.user!.name}');
      user.value = authResponse.data!.user;
      if(isGuest==true){
        await Get.putAsync(() => CartService().init());
        Get.offAllNamed(AppRoutes.mainScreen,arguments: GuestModel(isGuest: true)); // Navigate to dashboard

      } else {

      hasCompletedOnboarding = authResponse.data!.onboardingCompleted??false;
      isLoggedIn.value = true;
      // Send onboarding data to API after successful login
      // await _sendOnboardingData(authResponse.accessToken);
      if(user.value!.role.toString().toLowerCase().toString()==role) {
        _storageService.clearGuestMode();
        if (hasCompletedOnboarding) {
          _clearForm();
          try {
            await Get.putAsync(() => CartService().init());
          } catch (e) {
            print('Error initializing CartService: $e');
          }
          Get.offAllNamed(AppRoutes.mainScreen); // Navigate to dashboard
          Get.snackbar(
            'Success',
            'Welcome back, ${authResponse.data!.user!.name}!',
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        } else {
          Get.offAllNamed(AppRoutes.onboarding); // Navigate to dashboard

        }
      } else{
        _storageService.clearGuestMode();

        Get.offAllNamed(AppRoutes.trainerDashboard);
        Get.snackbar(
          'Success',
          'Welcome Back, ${authResponse.data!.user!.name}!',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      }
      }
    } catch (e) {
      print('AuthController: Login error: $e');
      _handleError(e);
    } finally {
      isLoading.value = false;
    }
  }

  /// Send onboarding data to API
  // Future<void> _sendOnboardingData(String authToken) async {
  //   try {
  //     // Check if we have onboarding data stored locally
  //     final onboardingData = _storageService.getOnboardingData();
  //     if (onboardingData != null) {
  //       print('Sending onboarding data to API');
  //       // Send onboarding data to API with authentication
  //       await _onboardingService.sendOnboardingDataWithAuth(onboardingData, authToken);
  //
  //       // Clear onboarding data after successful submission
  //       // Note: We don't clear the onboarding status, as that's used to determine
  //       // if the user has completed onboarding
  //       print('Onboarding data sent successfully');
  //     } else {
  //       print('No onboarding data found to send');
  //     }
  //   } catch (e) {
  //     print('Error sending onboarding data: $e');
  //     // Don't throw the error as we don't want to interrupt the login/registration process
  //   }
  // }

  /// Social login
  Future<void> socialLogin({
    required String provider,
    required String socialId,
    required String email,
    required String name,
  }) async {
bool hasCompletedOnboarding = false;
    // CORRECT: Access the singleton instance via the static getter.

    if (isLoading.value) return;

    // Clear previous error message
    errorMessageSignIn.value = '';

    try {
      isLoading.value = true;

      final request = SocialLoginRequest(
        provider: provider,
        socialId: socialId,
        email: email,
        name: name,
        deviceName: await _getDeviceName(),
      );

      print('AuthController: Sending social login request for $email');
      final authResponse = await _authService.socialLogin(request);
      
      user.value = authResponse.data!.user;
      hasCompletedOnboarding = authResponse.data!.onboardingCompleted??false;
      isLoggedIn.value = true;

      // Send onboarding data to API after successful social login
      if (hasCompletedOnboarding) {
        // Onboarding completed but no access token, go to login screen
        print('SplashScreen: Onboarding completed, navigating to login');
        _clearForm();
        Get.offAllNamed(AppRoutes.mainScreen);

        Get.snackbar(
          'Success',
          'Welcome back, ${authResponse.data!.user!.name}!',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      }else{
        // await _sendOnboardingData(authResponse.accessToken);
        Get.offAllNamed(AppRoutes.onboarding);


      }


    } catch (e) {
      print('AuthController: Social login error: $e');
      _handleError(e);
    } finally {
      isLoading.value = false;
    }
  }





  /// Forgot password
  Future<bool> forgotPassword(String email) async {
    if (isLoading.value) return false;

    // Clear previous error message
    errorMessageForgetPassword.value = '';
    if (email.isEmpty ) {
      MySnackBar(title: LangKeys.error.tr.capitalize.toString(), message: "email field cannot be empty", isError: true);

      return false;
    }else if(!GetUtils.isEmail(email)){
      MySnackBar(title: LangKeys.error.tr.capitalize.toString(), message: "email field is not validate", isError: true);

      return false;
    }
    final  token =  StorageService.instance.getAuthToken();
    var data = {
      "email": email.toString()
    };
    try {
          isLoading.value = true;

      final response = await _httpNetworkService.post(
        ApiConstants.baseUrl + ApiConstants.forgotPassword,
        body: data,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        showLoader: false,
        showSnackbarOnError: true,
        showSnackbarOnSuccess: false,
      );
      print(response);
      if(response["success"]==true){
        MySnackBar(title: LangKeys.success.tr.capitalize.toString(), message: response["message"].toString(), isError: false);
        return true;
      }else{
        MySnackBar(title: LangKeys.error.tr.capitalize.toString(), message: response["errors"]["email"].toString(), isError: true);
        return false;
      }
    } catch (e, s) {

      debugPrint('Login error: $e');
      debugPrint('Stack trace: $s');
      return false;
    } finally{
      isLoading.value =false;
    }
  }

  Future<bool> sendPasswordOtp(String email) async {
    if (isLoading.value) return false;

    errorMessageForgetPassword.value = '';
    if (email.isEmpty) {
      MySnackBar(
        title: LangKeys.error.tr.capitalize.toString(),
        message: "email field cannot be empty",
        isError: true,
      );
      return false;
    } else if (!GetUtils.isEmail(email)) {
      MySnackBar(
        title: LangKeys.error.tr.capitalize.toString(),
        message: "email field is not validate",
        isError: true,
      );
      return false;
    }

    try {
      isLoading.value = true;
      final response = await _httpNetworkService.post(
        ApiConstants.baseUrl + ApiConstants.forgotPasswordOtp,
        body: {"email": email},
        headers: {
          'Content-Type': 'application/json',
        },
        showLoader: false,
        showSnackbarOnError: true,
        showSnackbarOnSuccess: false,
      );

      if (response["success"] == true) {
        MySnackBar(
          title: LangKeys.success.tr.capitalize.toString(),
          message: response["message"].toString(),
          isError: false,
        );
        return true;
      } else {
        final message = response["message"]?.toString() ?? "Failed to send OTP";
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: message,
          isError: true,
        );
        return false;
      }
    } catch (e, s) {
      debugPrint('Send OTP error: $e');
      debugPrint('Stack trace: $s');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> resendPasswordOtp(String email) async {
    if (isLoading.value) return false;

    try {
      isLoading.value = true;
      final response = await _httpNetworkService.post(
        ApiConstants.baseUrl + ApiConstants.resendPasswordOtp,
        body: {"email": email},
        headers: {
          'Content-Type': 'application/json',
        },
        showLoader: false,
        showSnackbarOnError: true,
        showSnackbarOnSuccess: false,
      );

      if (response["success"] == true) {
        MySnackBar(
          title: LangKeys.success.tr.capitalize.toString(),
          message: response["message"].toString(),
          isError: false,
        );
        return true;
      } else {
        final message = response["message"]?.toString() ?? "Failed to resend OTP";
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: message,
          isError: true,
        );
        return false;
      }
    } catch (e, s) {
      debugPrint('Resend OTP error: $e');
      debugPrint('Stack trace: $s');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> verifyPasswordOtp({
    required String email,
    required String otp,
  }) async {
    if (isLoading.value) return false;

    if (otp.isEmpty) {
      MySnackBar(
        title: LangKeys.error.tr.capitalize.toString(),
        message: "otp field cannot be empty",
        isError: true,
      );
      return false;
    }

    try {
      isLoading.value = true;
      final response = await _httpNetworkService.post(
        ApiConstants.baseUrl + ApiConstants.verifyPasswordOtp,
        body: {"email": email, "otp": otp},
        headers: {
          'Content-Type': 'application/json',
        },
        showLoader: false,
        showSnackbarOnError: true,
        showSnackbarOnSuccess: false,
      );

      if (response["success"] == true) {
        MySnackBar(
          title: LangKeys.success.tr.capitalize.toString(),
          message: response["message"].toString(),
          isError: false,
        );
        return true;
      } else {
        final message = response["message"]?.toString() ?? "OTP verification failed";
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: message,
          isError: true,
        );
        return false;
      }
    } catch (e, s) {
      debugPrint('Verify OTP error: $e');
      debugPrint('Stack trace: $s');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> resetPasswordWithOtp({
    required String email,
    required String otp,
    required String password,
    required String passwordConfirmation,
  }) async {
    if (isLoading.value) return false;

    if (password.isEmpty || password.length < 8) {
      MySnackBar(
        title: LangKeys.error.tr.capitalize.toString(),
        message: "Password must be at least 8 characters",
        isError: true,
      );
      return false;
    }
    if (password != passwordConfirmation) {
      MySnackBar(
        title: LangKeys.error.tr.capitalize.toString(),
        message: "Passwords do not match",
        isError: true,
      );
      return false;
    }

    try {
      isLoading.value = true;
      final response = await _httpNetworkService.post(
        ApiConstants.baseUrl + ApiConstants.resetPasswordOtp,
        body: {
          "email": email,
          "otp": otp,
          "password": password,
          "password_confirmation": passwordConfirmation,
        },
        headers: {
          'Content-Type': 'application/json',
        },
        showLoader: false,
        showSnackbarOnError: true,
        showSnackbarOnSuccess: false,
      );

      if (response["success"] == true) {
        MySnackBar(
          title: LangKeys.success.tr.capitalize.toString(),
          message: response["message"].toString(),
          isError: false,
        );
        return true;
      } else {
        final message = response["message"]?.toString() ?? "Password reset failed";
        MySnackBar(
          title: LangKeys.error.tr.capitalize.toString(),
          message: message,
          isError: true,
        );
        return false;
      }
    } catch (e, s) {
      debugPrint('Reset password error: $e');
      debugPrint('Stack trace: $s');
      return false;
    } finally {
      isLoading.value = false;
    }
  }


  /// Reset password
  // Future<void> resetPassword({
  //   required String token,
  //   required String email,
  //   required String password,
  //   required String passwordConfirmation,
  // }) async {
  //   if (isLoading.value) return;
  //
  //   // Clear previous error message
  //   errorMessageForgetPassword.value = '';
  //
  //   if (!_validateResetPassword(email, password, passwordConfirmation)) {
  //     return;
  //   }
  //
  //   try {
  //     isLoading.value = true;
  //
  //     await _authService.resetPassword(
  //       token: token,
  //       email: email,
  //       password: password,
  //       passwordConfirmation: passwordConfirmation,
  //     );
  //
  //     Get.snackbar(
  //       'Success',
  //       'Password reset successfully',
  //       backgroundColor: Colors.green,
  //       colorText: Colors.white,
  //     );
  //
  //     Get.offAllNamed(AppRoutes.login); // Navigate to login
  //   } catch (e) {
  //     print('AuthController: Reset password error: $e');
  //     _handleError(e);
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  /// Logout user
  Future<void> logout() async {
    try {
      await _authService.logout();
    } catch (e) {
      print('Error during logout: $e');
    } finally {
      // Clear user data regardless of API result
      user.value = null;
      isLoggedIn.value = false;
      
      // Clear onboarding status
      _storageService.setOnboardingStatus(false);
      
      // Navigate to login screen
      // Get.offAllNamed(AppRoutes.login);
      
      Get.snackbar(
        'Success',
        'You have been logged out',
        backgroundColor: Colors.blue,
        colorText: Colors.white,
      );
    }
  }

  /// Validate registration form
  bool _validateRegistration(
    String name,
    String email,
    String password,
    String passwordConfirmation,
    bool termsAccepted,
  ) {
    if (name.isEmpty) {
      errorMessageSignUp.value = 'Please enter your name';
      return false;
    }
    
    if (email.isEmpty || !GetUtils.isEmail(email)) {
      errorMessageSignUp.value = 'Please enter a valid email address';
      return false;
    }
    
    if (password.isEmpty || password.length < 8) {
      errorMessageSignUp.value = 'Password must be at least 8 characters';
      return false;
    }
    
    if (password != passwordConfirmation) {
      errorMessageSignUp.value = 'Passwords do not match';
      return false;
    }
    
    if (!termsAccepted) {
      errorMessageSignUp.value = 'Please accept the terms and conditions';
      return false;
    }
    
    return true;
  }

  /// Validate login form
  bool _validateLogin(String email, String password) {
    if (email.isEmpty || !GetUtils.isEmail(email)) {
      errorMessageSignIn.value = 'Please enter a valid email address';
      return false;
    }
    
    if (password.isEmpty) {
      errorMessageSignIn.value = 'Please enter your password';
      return false;
    }
    
    return true;
  }

  /// Validate reset password form
  // bool _validateResetPassword(
  //   String email,
  //   String password,
  //   String passwordConfirmation,
  // ) {
  //   if (email.isEmpty || !GetUtils.isEmail(email)) {
  //     errorMessage.value = 'Please enter a valid email address';
  //     return false;
  //   }
  //
  //   if (password.isEmpty || password.length < 8) {
  //     errorMessage.value = 'Password must be at least 8 characters';
  //     return false;
  //   }
  //
  //   if (password != passwordConfirmation) {
  //     errorMessage.value = 'Passwords do not match';
  //     return false;
  //   }
  //
  //   return true;
  // }

  /// Handle API errors
  void _handleError( error) {
    String errorMessage = 'An error occurred';

    if (error is ApiException) {
      errorMessage = error.message.toString();
      print("kajsdlkajsd");
      Get.back();

    } else if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          errorMessage = 'Connection timeout. Please check your internet connection.';
          break;
        case DioExceptionType.badResponse:
          errorMessage = 'Server error. Please try again later.';
          break;
        case DioExceptionType.cancel:
          errorMessage = 'Request was cancelled.';
          break;
        case DioExceptionType.unknown:
          errorMessage = 'Unknown error occurred.';
          break;
        default:
          errorMessage = 'An error occurred.';
      }
    } else if (error is DioException) {
      errorMessage = error.response!.data.toString();
    }

    // Set the error message for UI display instead of showing snackbar
    this.errorMessageCommon.value = errorMessage;
  }

  /// Get device name for auth requests
  Future<String> _getDeviceName() async {
    final deviceInfoPlugin = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      final androidInfo = await deviceInfoPlugin.androidInfo;
      return "${androidInfo.manufacturer} ${androidInfo.model}";
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfoPlugin.iosInfo;
      return iosInfo.utsname.machine; // e.g. "iPhone14,3"
    } else {
      return "Unknown Device";
    }
  }

  /// Clear form fields
  void _clearForm() {
    emailController.clear();
    passwordController.clear();
    nameController.clear();
    passwordConfirmationController.clear();
    forgotEmailController.clear();
  }
}
