import 'dart:io';

import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_app_button.dart';
import 'package:fitwnata_app/core/components/custom_snackbar_widget.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/core/components/loading_utils.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/auth/controllers/google_login.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import './sign_up_screen.dart';
import '../controllers/auth_controller.dart';

// --- CONSTANTS ---
const Color kPrimaryColor = Color(0xFF0D5D5D);
const Color kLightGreyColor = Color(0xFFF3F4F6); // For TextField background

class LoginScreen extends StatelessWidget {
  LoginScreen({Key? key}) : super(key: key);
  final AuthController authController = Get.put(AuthController());
  final StorageService _storageService = StorageService.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(
      //   leading: Obx(() => authController.isLoading.value
      //       ? const SizedBox.shrink()
      //       : IconButton(
      //           onPressed: () => Get.back(),
      //           icon: const Icon(Icons.arrow_back),
      //         )),
      //   backgroundColor: Colors.white,
      //   elevation: 0,
      //   iconTheme: const IconThemeData(color: Colors.black),
      // ),
      body: Obx(
        () => authController.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : _buildLoginForm(context, authController),
      ),
    );
  }

  Widget _buildLoginForm(BuildContext context, AuthController authController) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: _buildLanguageSelector(),
            ),
            Image.asset(
              'assets/images/logo.png',
              height: 150,
              fit: BoxFit.contain,
            ),
            Text(
              LangKeys.signIn.tr.capitalize.toString(),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            // Display error message if any
            Obx(
              () => authController.errorMessageSignIn.value.isNotEmpty
                  ? Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red.withOpacity(0.3)),
                      ),
                      child: Text(
                        authController.errorMessageSignIn.value,
                        style: const TextStyle(color: Colors.red, fontSize: 14),
                        textAlign: TextAlign.center,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            _buildEmailField(authController),
            const SizedBox(height: 16),
            _buildPasswordField(authController),
            const SizedBox(height: 8),
            _buildForgotPasswordLink(),
            const SizedBox(height: 24),
            _buildSignInAsGuest(authController),
            const SizedBox(height: 8),
            _buildSignInButton(authController),
            const SizedBox(height: 20),
            _buildCreateAccountLink(),
            const SizedBox(height: 24),
            _buildDivider(),
            const SizedBox(height: 24),
            _buildSocialLogins(context, authController),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageSelector() {
    final current = Get.locale ?? const Locale('en', 'US');
    final currentKey = '${current.languageCode}_${current.countryCode ?? ''}';
    final items = <_LanguageOption>[
      const _LanguageOption('English', Locale('en', 'US')),
      const _LanguageOption('Français', Locale('fr', 'FR')),
      const _LanguageOption('العربية', Locale('ar', 'SA')),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: items.any((i) => i.key == currentKey)
              ? currentKey
              : items.first.key,
          icon: const Icon(Icons.keyboard_arrow_down, size: 20),
          borderRadius: BorderRadius.circular(14),
          dropdownColor: Colors.white,
          items: items
              .map(
                (opt) => DropdownMenuItem<String>(
                  value: opt.key,
                  child: Text(opt.label),
                ),
              )
              .toList(),
          onChanged: (value) async {
            final selected = items.firstWhere(
              (e) => e.key == value,
              orElse: () => items.first,
            );
            await _storageService.setLanguageCode(selected.locale.languageCode);
            await _storageService.setCountryCode(
              selected.locale.countryCode ?? '',
            );
            Get.updateLocale(selected.locale);
          },
        ),
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildEmailField(AuthController authController) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LangKeys.emailAddress.tr.capitalize.toString(),
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: authController.emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: _buildInputDecoration(
            hintText: LangKeys.enterEmailAddress.tr.capitalize.toString(),
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField(AuthController authController) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LangKeys.password.tr.capitalize.toString(),
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Obx(
          () => TextField(
            controller: authController.passwordController,
            obscureText: !authController.isPasswordVisible.value,
            decoration: _buildInputDecoration(
              hintText: LangKeys.enterPassword.tr.capitalize.toString(),
              suffixIcon: IconButton(
                icon: Icon(
                  authController.isPasswordVisible.value
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: Colors.grey,
                ),
                onPressed: authController.togglePasswordVisibility,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildForgotPasswordLink() {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () => Get.toNamed(AppRoutes.forgotPasswordOtp),
        child: Text(
          LangKeys.forgotPassword.tr.capitalize.toString(),
          style: TextStyle(color: AppColors.backgroundColor),
        ),
      ),
    );
  }

  Widget _buildSignInButton(AuthController authController) {
    return Obx(
      () => ElevatedButton(
        onPressed: authController.isLoading.value
            ? null
            : () => authController.login(
                email: authController.emailController.text,
                password: authController.passwordController.text,
                isGuest: false,
              ),
        style: ElevatedButton.styleFrom(
          backgroundColor: kPrimaryColor,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: authController.isLoading.value
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 3,
                ),
              )
            : Text(
                LangKeys.signIn.tr.capitalize.toString(),
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
      ),
    );
  }

  // --- HELPER WIDGETS (Unchanged) ---
  InputDecoration _buildInputDecoration({
    required String hintText,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(color: Colors.grey),
      filled: true,
      fillColor: kLightGreyColor,
      suffixIcon: suffixIcon,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: kPrimaryColor, width: 2),
      ),
    );
  }

  // This helper is no longer used directly, but kept for reference or future use.
  Widget _buildPrimaryButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildCreateAccountLink() {
    return Center(
      child: RichText(
        text: TextSpan(
          text: LangKeys.dontHaveAnAccount.tr.capitalize.toString(),
          style: const TextStyle(color: Colors.black54, fontSize: 14),
          children: [
            TextSpan(
              text: LangKeys.createAccount.tr.capitalize.toString(),
              style: const TextStyle(
                color: kPrimaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  authController.emailController.clear();
                  authController.passwordController.clear();
                  Get.to(() => SignUpScreen());
                },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        Expanded(child: Divider(thickness: 1)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            LangKeys.or.capitalize.toString(),
            style: TextStyle(color: Colors.black54),
          ),
        ),
        Expanded(child: Divider(thickness: 1)),
      ],
    );
  }

  Widget _buildSocialLogins(
    BuildContext context,
    AuthController authController,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildSocialButton('assets/images/google_logo.png', () async {
          // TODO: Implement Google login

          try {
            final user = await GoogleLogin().signInWithGoogle();
            if (user != null) {
              debugPrint(
                "Google Login Success\nName: ${user.displayName}\nEmail: ${user.email}",
              );
              await authController.socialLogin(
                provider: 'google',
                socialId: user.uid.toString(),
                email: user.email.toString(),
                name: user.displayName.toString(),
              );
            } else {
              debugPrint("Google Login Cancelled");
            }
          } catch (e) {
            debugPrint("Google Login Failed: $e");
          } finally {
            // LoaderUtil.hide();
          }
        }),
        const SizedBox(width: 20),
        Platform.isIOS
            ? Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade300, width: 1),
                ),
                child: appButton(
                  "",
                  btnColor: AppColors.white,
                  // btnBoarder: Border.all(color: AppColors.borderColor),
                  prefixWidget: Image(
                    image: AssetImage("assets/images/apple_logo.png"),
                    height: 28,
                  ),
                  // fontSize: 20,
                  onTap: () async {
                    try {
                      LoaderUtil.show();
                      final user = await SignInWithApple.getAppleIDCredential(
                        scopes: [
                          AppleIDAuthorizationScopes.email,
                          AppleIDAuthorizationScopes.fullName,
                        ],
                      );
                      debugPrint(
                        "Apple Login Success\nName: ${user.givenName}\nEmail: ${user.email}\nIdentifier: ${user.userIdentifier}",
                      );
                      await authController.socialLogin(
                        name: user.givenName.toString(),
                        email: user.email.toString(),
                        provider: "apple",
                        socialId: user.userIdentifier.toString(),
                      );
                    } finally {
                      LoaderUtil.hide();
                    }
                  },
                ),
              )
            : SizedBox.shrink(),
        // const SizedBox(width: 20),
        // _buildSocialButton('assets/images/facebook_logo.png', () async {
        //   // Implement Facebook login
        //   try {
        //     // Trigger the Facebook login
        //     final LoginResult loginResult = await FacebookAuth.instance.login();
        //
        //     // Check the login result
        //     if (loginResult.status == LoginStatus.success) {
        //       // Get the access token
        //       final AccessToken accessToken = loginResult.accessToken!;
        //
        //       // Get user data from Facebook
        //       final userData = await FacebookAuth.instance.getUserData();
        //
        //       // Call the auth controller to handle social login
        //       await authController.socialLogin(
        //         provider: 'facebook',
        //         socialId: userData['id'] as String,
        //         email: userData['email'] as String? ?? '${userData['id']}@facebook.com',
        //         name: userData['name'] as String,
        //       );
        //     } else {
        //       // Handle login failure
        //       Get.snackbar(
        //         'Login Failed',
        //         'Failed to login with Facebook: ${loginResult.message}',
        //         backgroundColor: Colors.red,
        //         colorText: Colors.white,
        //       );
        //     }
        //   } catch (e) {
        //     print('Facebook login error: $e');
        //     Get.snackbar(
        //       'Error',
        //       'An error occurred during Facebook login',
        //       backgroundColor: Colors.red,
        //       colorText: Colors.white,
        //     );
        //   }
        // }),
      ],
    );
  }

  Widget _buildSocialButton(String assetPath, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(28),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey.shade300, width: 1),
        ),
        child: Image.asset(assetPath, height: 28, width: 28),
      ),
    );
  }

  void _showForgotPasswordDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon Header
              CircleAvatar(
                radius: 30,
                backgroundColor: kPrimaryColor.withOpacity(0.1),
                child: Icon(Icons.lock_reset, color: kPrimaryColor, size: 28),
              ),
              const SizedBox(height: 16),

              // Title
              Text(
                LangKeys.resetPassword.tr.capitalize.toString(),
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: kPrimaryColor,
                ),
              ),
              const SizedBox(height: 8),

              // Subtitle
              Text(
                LangKeys
                    .enterYourEmailAddressToReceiveAPasswordResetLink
                    .tr
                    .capitalize
                    .toString(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 20),

              // Email TextField
              Container(
                decoration: BoxDecoration(
                  color: kLightGreyColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: authController.forgotEmailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: LangKeys.enterEmailAddress.tr.capitalize
                        .toString(),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Action Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Cancel
                  TextButton(
                    onPressed: () => Get.back(),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.grey[600],
                    ),
                    child: Text(LangKeys.cancel.tr.capitalize.toString()),
                  ),

                  // Send Reset Link
                  Obx(
                    () => ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                      ),
                      onPressed: authController.isLoading.value
                          ? null
                          : () async {
                              final email =
                                  authController.forgotEmailController.text;
                              final isTrue = await authController
                                  .sendPasswordOtp(email);
                              if (isTrue) {
                                authController.forgotEmailController.clear();
                                Get.close(1);
                                _showOtpDialog(email);
                              }
                            },
                      child: authController.isLoading.value
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              LangKeys.sendResetLink.tr.capitalize.toString(),
                              style: const TextStyle(color: Colors.white),
                            ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showOtpDialog(String email) {
    authController.otpController.clear();

    final defaultPinTheme = PinTheme(
      width: 46,
      height: 46,
      textStyle: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      decoration: BoxDecoration(
        color: kLightGreyColor,
        borderRadius: BorderRadius.circular(12),
      ),
    );

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: kPrimaryColor.withOpacity(0.1),
                child: Icon(Icons.verified, color: kPrimaryColor, size: 28),
              ),
              const SizedBox(height: 16),
              Text(
                LangKeys.enterOtp.tr.capitalize.toString(),
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: kPrimaryColor,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                LangKeys.otpSentToEmail.tr.capitalize.toString(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 20),
              Pinput(
                controller: authController.otpController,
                length: 6,
                defaultPinTheme: defaultPinTheme,
                separatorBuilder: (_) => const SizedBox(width: 8),
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: authController.isLoading.value
                      ? null
                      : () async {
                          await authController.resendPasswordOtp(email);
                        },
                  child: Text(
                    LangKeys.resendCode.tr.capitalize.toString(),
                    style: TextStyle(color: kPrimaryColor),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () => Get.back(),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.grey[600],
                    ),
                    child: Text(LangKeys.cancel.tr.capitalize.toString()),
                  ),
                  Obx(
                    () => ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                      ),
                      onPressed: authController.isLoading.value
                          ? null
                          : () async {
                              final otp = authController.otpController.text
                                  .trim();
                              final verified = await authController
                                  .verifyPasswordOtp(email: email, otp: otp);
                              if (verified) {
                                Get.back();
                                _showResetPasswordDialog(email, otp);
                              }
                            },
                      child: authController.isLoading.value
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              LangKeys.verifyOtp.tr.capitalize.toString(),
                              style: const TextStyle(color: Colors.white),
                            ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showResetPasswordDialog(String email, String otp) {
    authController.newPasswordController.clear();
    authController.confirmNewPasswordController.clear();

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: kPrimaryColor.withOpacity(0.1),
                child: Icon(Icons.lock_reset, color: kPrimaryColor, size: 28),
              ),
              const SizedBox(height: 16),
              Text(
                LangKeys.resetPassword.tr.capitalize.toString(),
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: kPrimaryColor,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: kLightGreyColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: authController.newPasswordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: LangKeys.newPassword.tr.capitalize.toString(),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: kLightGreyColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: authController.confirmNewPasswordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: LangKeys.confirmNewPassword.tr.capitalize
                        .toString(),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () => Get.back(),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.grey[600],
                    ),
                    child: Text(LangKeys.cancel.tr.capitalize.toString()),
                  ),
                  Obx(
                    () => ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                      ),
                      onPressed: authController.isLoading.value
                          ? null
                          : () async {
                              final success = await authController
                                  .resetPasswordWithOtp(
                                    email: email,
                                    otp: otp,
                                    password: authController
                                        .newPasswordController
                                        .text,
                                    passwordConfirmation: authController
                                        .confirmNewPasswordController
                                        .text,
                                  );
                              if (success) {
                                authController.otpController.clear();
                                authController.newPasswordController.clear();
                                authController.confirmNewPasswordController
                                    .clear();
                                Get.back();
                              }
                            },
                      child: authController.isLoading.value
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              LangKeys.done.tr.capitalize.toString(),
                              style: const TextStyle(color: Colors.white),
                            ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  _buildSignInAsGuest(AuthController authController) {
    return Obx(() {
      return Center(
        child: GestureDetector(
          onTap: authController.isLoading.value
              ? null
              : () => authController.login(
                  email: "guestuser@fitwnata.com",
                  password: "12345678",
                  isGuest: true,
                ),
          child: appText(
            "Continue as Guest",
            fontSize: 18,
            color: AppColors.appColor,
            fontWeight: FontWeight.w700,
          ),
        ),
      );
    });
  }
}

class _LanguageOption {
  final String label;
  final Locale locale;
  const _LanguageOption(this.label, this.locale);

  String get key => '${locale.languageCode}_${locale.countryCode ?? ''}';
}
