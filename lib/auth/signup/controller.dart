import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app/routes/app_pages.dart';

class SignupController extends GetxController {
  // ── Form State ─────────────────────────────────────────────────────────────
  final nameController     = TextEditingController();
  final mobileController   = TextEditingController();
  final emailController    = TextEditingController();
  final passwordController = TextEditingController();

  final nameFocus     = FocusNode();
  final mobileFocus   = FocusNode();
  final emailFocus    = FocusNode();
  final passwordFocus = FocusNode();

  // ── Observables ────────────────────────────────────────────────────────────
  final isLoading         = false.obs;
  final isPasswordVisible = false.obs;
  final agreeToTerms      = false.obs;
  final password          = ''.obs;

  // ── Field Errors ───────────────────────────────────────────────────────────
  final nameError     = ''.obs;
  final mobileError   = ''.obs;
  final emailError    = ''.obs;
  final passwordError = ''.obs;
  final termsError    = ''.obs;

  final passwordStrength = 0.obs;

  // ── Role-based Styles (Static for this view session) ──────────────────────
  late final String userRole;
  late final bool isLandlord;
  late final Color primaryColor;
  late final Color gradientEnd;
  late final Color lightColor;

  @override
  void onInit() {
    super.onInit();
    userRole = (Get.arguments?['role'] ?? 'landlord') as String;
    isLandlord = userRole == 'landlord';
    primaryColor = isLandlord ? const Color(0xFF1565C0) : const Color(0xFF15803D);
    gradientEnd = isLandlord ? const Color(0xFF1E88E5) : const Color(0xFF22C55E);
    lightColor = isLandlord ? const Color(0xFFE8F0FD) : const Color(0xFFE6F7F0);
  }

  void togglePassword() => isPasswordVisible.toggle();

  void toggleTerms(bool? val) {
    agreeToTerms.value = val ?? false;
    if (agreeToTerms.value) termsError.value = '';
  }

  void checkPasswordStrength(String value) {
    password.value = value;
    int strength = 0;
    if (value.length >= 6) strength++;
    if (value.length >= 10) strength++;
    if (RegExp(r'[A-Z]').hasMatch(value)) strength++;
    if (RegExp(r'[0-9]').hasMatch(value)) strength++;
    if (RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(value)) strength++;
    passwordStrength.value = strength > 4 ? 4 : strength;
    passwordError.value = '';
  }

  String get strengthLabel {
    switch (passwordStrength.value) {
      case 1: return 'Weak';
      case 2: return 'Fair';
      case 3: return 'Good';
      case 4: return 'Strong';
      default: return '';
    }
  }

  Color get strengthColor {
    switch (passwordStrength.value) {
      case 1: return const Color(0xFFDC2626);
      case 2: return const Color(0xFFB45309);
      case 3: return const Color(0xFF1565C0);
      case 4: return const Color(0xFF15803D);
      default: return Colors.transparent;
    }
  }

  bool _validate() {
    bool valid = true;
    if (nameController.text.trim().isEmpty) {
      nameError.value = 'Full name is required';
      valid = false;
    }
    if (mobileController.text.trim().length != 10) {
      mobileError.value = 'Enter a valid 10-digit mobile number';
      valid = false;
    }
    if (!GetUtils.isEmail(emailController.text.trim())) {
      emailError.value = 'Enter a valid email address';
      valid = false;
    }
    if (passwordController.text.length < 6) {
      passwordError.value = 'Password must be at least 6 characters';
      valid = false;
    }
    if (!agreeToTerms.value) {
      termsError.value = 'You must agree to the Terms & Privacy Policy';
      valid = false;
    }
    return valid;
  }

  Future<void> onSignUp() async {
    if (!_validate()) return;
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2));
    isLoading.value = false;
    Get.toNamed(Routes.OTP, arguments: {'role': userRole, 'contact': mobileController.text.trim()});
  }

  void goToLogin() => Get.back();

  @override
  void onClose() {
    nameController.dispose();
    mobileController.dispose();
    emailController.dispose();
    passwordController.dispose();
    nameFocus.dispose();
    mobileFocus.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
    super.onClose();
  }
}
