import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './login_screen.dart';
import '../controllers/auth_controller.dart';

// --- CONSTANTS ---
const Color kPrimaryColor = Color(0xFF0D5D5D);
const Color kLightGreyColor = Color(0xFFF3F4F6);

class SignUpScreen extends StatelessWidget {
   SignUpScreen({Key? key}) : super(key: key);
  final AuthController authController = Get.put(AuthController());
  final StorageService _storageService = StorageService.instance;

  @override
  Widget build(BuildContext context) {
    final RxBool termsAccepted = false.obs;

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

      body: Obx(() => authController.isLoading.value 
          ? const Center(child: CircularProgressIndicator())
          : _buildSignUpForm(authController, termsAccepted)),
    );
  }

  Widget _buildSignUpForm(AuthController authController, RxBool termsAccepted) {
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
            const SizedBox(height: 10),
            Image.asset(
              'assets/images/logo.png',
              height: 150,
              fit: BoxFit.contain,

            ),
            const SizedBox(height: 24),
             Text(
              LangKeys.createAccount.tr.capitalize.toString(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            // Display error message if any
            Obx(() => authController.errorMessageSignUp.value.isNotEmpty
                ? Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.red.withOpacity(0.3)),
                    ),
                    child: Text(
                      authController.errorMessageSignUp.value,
                      style: const TextStyle(color: Colors.red, fontSize: 14),
                      textAlign: TextAlign.center,
                    ),
                  )
                : const SizedBox.shrink()),
            _buildNameField(authController),
            const SizedBox(height: 16),
            _buildEmailField(authController),
            const SizedBox(height: 16),
            _buildPasswordField(authController),
            const SizedBox(height: 16),
            _buildConfirmPasswordField(authController),
            const SizedBox(height: 16),
            _buildTermsCheckbox(termsAccepted),
            const SizedBox(height: 24),
            _buildSignUpButton(authController, termsAccepted),
            const SizedBox(height: 20),
            _buildLoginLink(),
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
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
          value: items.any((i) => i.key == currentKey) ? currentKey : items.first.key,
          icon: const Icon(Icons.keyboard_arrow_down, size: 20),
          borderRadius: BorderRadius.circular(14),
          dropdownColor: Colors.white,
          items: items
              .map((opt) => DropdownMenuItem<String>(
                    value: opt.key,
                    child: Text(opt.label),
                  ))
              .toList(),
          onChanged: (value) async {
            final selected = items.firstWhere(
              (e) => e.key == value,
              orElse: () => items.first,
            );
            await _storageService.setLanguageCode(selected.locale.languageCode);
            await _storageService.setCountryCode(selected.locale.countryCode ?? '');
            Get.updateLocale(selected.locale);
          },
        ),
      ),
    );
  }
  Widget _buildNameField(AuthController authController) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Text(LangKeys.fullName.tr.capitalize.toString(), style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        TextField(
          controller: authController.nameController,
          decoration: _buildInputDecoration(hintText: LangKeys.enterFullName.tr.capitalize.toString()),
        ),
      ],
    );
  }

  Widget _buildEmailField(AuthController authController) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Text(LangKeys.emailAddress.tr.capitalize.toString(), style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        TextField(
          controller: authController.emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: _buildInputDecoration(hintText: LangKeys.enterEmailAddress.tr.capitalize.toString()),
        ),
      ],
    );
  }

  Widget _buildPasswordField(AuthController authController) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Text(LangKeys.password.tr.capitalize.toString(), style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        Obx(() => TextField(
          controller: authController.passwordController,
          obscureText: !authController.isPasswordVisible.value,
          decoration: _buildInputDecoration(
            hintText: LangKeys.enterPassword.tr.capitalize.toString(),
            suffixIcon: IconButton(
              icon: Icon(
                authController.isPasswordVisible.value 
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined ,
                color: Colors.grey,
              ),
              onPressed: authController.togglePasswordVisibility,
            ),
          ),
        )),
      ],
    );
  }

  Widget _buildConfirmPasswordField(AuthController authController) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Text(LangKeys.confirmPassword.tr.capitalize.toString(), style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        Obx(() => TextField(
          controller: authController.passwordConfirmationController,
          obscureText: !authController.isConfirmPasswordVisible.value,
          decoration: _buildInputDecoration(
            hintText: LangKeys.confirmYourPassword.tr.capitalize.toString(),
            suffixIcon: IconButton(
              icon: Icon(
                authController.isConfirmPasswordVisible.value 
                    ?  Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: Colors.grey,
              ),
              onPressed: authController.toggleConfirmPasswordVisibility,
            ),
          ),
        )),
      ],
    );
  }

  Widget _buildTermsCheckbox(RxBool termsAccepted) {
    return Row(
      children: [
        Obx(() => Checkbox(
          value: termsAccepted.value,
          onChanged: (value) => termsAccepted.value = value ?? false,
          activeColor: kPrimaryColor,
        )),
        Expanded(
          child: RichText(
            text: TextSpan(
              text: "${LangKeys.iAgreeTo.tr.capitalize.toString()} ",
              style: const TextStyle(color: Colors.black54, fontSize: 14),
              children: [
                TextSpan(
                  text: LangKeys.termsOfService.tr.capitalize.toString(),
                  style: const TextStyle(color: kPrimaryColor, fontWeight: FontWeight.bold),
                  recognizer: TapGestureRecognizer()..onTap = () {
                    // TODO: Show terms of service
                  },
                ),
                 TextSpan(text: ' ${LangKeys.and.tr.capitalize.toString()} '),
                TextSpan(
                  text: LangKeys.privacyPolicy.tr.capitalize.toString(),
                  style: const TextStyle(color: kPrimaryColor, fontWeight: FontWeight.bold),
                  recognizer: TapGestureRecognizer()..onTap = () {
                    // TODO: Show privacy policy
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSignUpButton(AuthController authController, RxBool termsAccepted) {
    return Obx(() => ElevatedButton(
      onPressed: authController.isLoading.value 
          ? null 
          : () => authController.register(
                name: authController.nameController.text,
                email: authController.emailController.text,
                password: authController.passwordController.text,
                passwordConfirmation: authController.passwordConfirmationController.text,
                termsAccepted: termsAccepted.value,
              ),
      style: ElevatedButton.styleFrom(
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
          :  Text(
              LangKeys.createAccount.tr.capitalize.toString(),
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
    ));
  }

  Widget _buildLoginLink() {
    return Center(
      child: RichText(
        text: TextSpan(
          text: LangKeys.alreadyHaveAnAccount.tr.capitalize.toString(),
          style: const TextStyle(color: Colors.black54, fontSize: 14),
          children: [
            TextSpan(
              text:LangKeys.signIn.tr.capitalize.toString(),
              style: const TextStyle(color: kPrimaryColor, fontWeight: FontWeight.bold, fontSize: 14),
              recognizer: TapGestureRecognizer()..onTap = () {
                authController.emailController.clear();
                authController.passwordController.clear();
                Get.offAll(() =>  LoginScreen());
              },
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration({required String hintText, Widget? suffixIcon}) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(color: Colors.grey),
      filled: true,
      fillColor: kLightGreyColor,
      suffixIcon: suffixIcon,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: kPrimaryColor, width: 2)),
    );
  }
}

class _LanguageOption {
  final String label;
  final Locale locale;
  const _LanguageOption(this.label, this.locale);

  String get key => '${locale.languageCode}_${locale.countryCode ?? ''}';
}
