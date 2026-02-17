import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:fitwnata_app/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

import '../../../core/app_colors.dart';
import '../../../core/routes/app_pages.dart';
import '../controllers/auth_controller.dart';

class ForgotPasswordOtpScreen extends StatefulWidget {
  const ForgotPasswordOtpScreen({Key? key}) : super(key: key);

  @override
  State<ForgotPasswordOtpScreen> createState() => _ForgotPasswordOtpScreenState();
}

class _ForgotPasswordOtpScreenState extends State<ForgotPasswordOtpScreen> {
  final AuthController authController = Get.put(AuthController());
  final StorageService _storageService = StorageService.instance;
  int _step = 0;
  String _email = '';
  String _otp = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Text(
          LangKeys.resetPassword.tr.capitalize.toString(),
          style: const TextStyle(color: Colors.black),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: _buildLanguageSelector(),
              ),
              const SizedBox(height: 12),
              _buildHeader(),
              const SizedBox(height: 20),
              _buildStepCard(context),
            ],
          ),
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

  Widget _buildHeader() {
    final title = _step == 0
        ? LangKeys.sendOtp.tr.capitalize.toString()
        : LangKeys.resetPassword.tr.capitalize.toString();
    return Column(
      children: [
        CircleAvatar(
          radius: 36,
          backgroundColor: AppColors.backgroundColor.withOpacity(0.1),
          child: Icon(Icons.lock_reset,
              color: AppColors.backgroundColor, size: 32),
        ),
        const SizedBox(height: 16),
        Text(
          title,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.backgroundColor,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          LangKeys.enterEmailToReceiveOtp.tr.capitalize.toString(),
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: Colors.grey[700]),
        ),
      ],
    );
  }

  Widget _buildStepCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_step == 0) _buildEmailStep(),
          if (_step == 1) _buildOtpStep(),
          if (_step == 2) _buildResetStep(),
        ],
      ),
    );
  }

  Widget _buildEmailStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _label(LangKeys.emailAddress.tr.capitalize.toString()),
        const SizedBox(height: 8),
        _textField(
          controller: authController.forgotEmailController,
          hint: LangKeys.enterEmailAddress.tr.capitalize.toString(),
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 20),
        Obx(() => _primaryButton(
              text: LangKeys.sendOtp.tr.capitalize.toString(),
              loading: authController.isLoading.value,
              onPressed: () async {
                final email = authController.forgotEmailController.text.trim();
                final ok = await authController.sendPasswordOtp(email);
                if (ok) {
                  setState(() {
                    _email = email;
                    _step = 1;
                  });
                }
              },
            )),
      ],
    );
  }

  Widget _buildOtpStep() {
    final pinTheme = PinTheme(
      width: 46,
      height: 46,
      textStyle: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor2,
        borderRadius: BorderRadius.circular(12),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _label(LangKeys.enterOtp.tr.capitalize.toString()),
        const SizedBox(height: 8),
        Pinput(
          controller: authController.otpController,
          length: 6,
          defaultPinTheme: pinTheme,
          separatorBuilder: (_) => const SizedBox(width: 8),
        ),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: authController.isLoading.value
                ? null
                : () async {
                    await authController.resendPasswordOtp(_email);
                  },
            child: Text(
              LangKeys.resendCode.tr.capitalize.toString(),
              style: TextStyle(color: AppColors.backgroundColor),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: () {
                  setState(() => _step = 0);
                },
                child: Text(LangKeys.cancel.tr.capitalize.toString()),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Obx(() => _primaryButton(
                    text: LangKeys.verifyOtp.tr.capitalize.toString(),
                    loading: authController.isLoading.value,
                    onPressed: () async {
                      final otp = authController.otpController.text.trim();
                      final ok = await authController.verifyPasswordOtp(
                        email: _email,
                        otp: otp,
                      );
                      if (ok) {
                        setState(() {
                          _otp = otp;
                          _step = 2;
                        });
                      }
                    },
                  )),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildResetStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _label(LangKeys.newPassword.tr.capitalize.toString()),
        const SizedBox(height: 8),
        _textField(
          controller: authController.newPasswordController,
          hint: LangKeys.newPassword.tr.capitalize.toString(),
          obscureText: true,
        ),
        const SizedBox(height: 12),
        _label(LangKeys.confirmNewPassword.tr.capitalize.toString()),
        const SizedBox(height: 8),
        _textField(
          controller: authController.confirmNewPasswordController,
          hint: LangKeys.confirmNewPassword.tr.capitalize.toString(),
          obscureText: true,
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: () {
                  setState(() => _step = 1);
                },
                child: Text(LangKeys.cancel.tr.capitalize.toString()),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Obx(() => _primaryButton(
                    text: LangKeys.done.tr.capitalize.toString(),
                    loading: authController.isLoading.value,
                    onPressed: () async {
                      final ok = await authController.resetPasswordWithOtp(
                        email: _email,
                        otp: _otp,
                        password: authController.newPasswordController.text,
                        passwordConfirmation:
                            authController.confirmNewPasswordController.text,
                      );
                      if (ok) {
                        authController.forgotEmailController.clear();
                        authController.otpController.clear();
                        authController.newPasswordController.clear();
                        authController.confirmNewPasswordController.clear();
                        Get.offAllNamed(AppRoutes.login);
                      }
                    },
                  )),
            ),
          ],
        ),
      ],
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.backgroundColor2,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 14,
          ),
        ),
      ),
    );
  }

  Widget _primaryButton({
    required String text,
    required bool loading,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
      onPressed: loading ? null : onPressed,
      child: loading
          ? const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
          : Text(
              text,
              style: const TextStyle(color: Colors.white),
            ),
    );
  }
}

class _LanguageOption {
  final String label;
  final Locale locale;
  const _LanguageOption(this.label, this.locale);

  String get key => '${locale.languageCode}_${locale.countryCode ?? ''}';
}
