import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app/routes/app_pages.dart';

class LoginController extends GetxController {
  // ── Form ───────────────────────────────────────────────────────────────────
  final contactController = TextEditingController();
  final passwordController = TextEditingController();
  final List<TextEditingController> otpControllers =
  List.generate(4, (_) => TextEditingController());
  final List<FocusNode> otpFocusNodes =
  List.generate(4, (_) => FocusNode());

  // ── State ──────────────────────────────────────────────────────────────────
  final isOtpSent       = false.obs;
  final isLoading       = false.obs;
  final isResending     = false.obs;
  final isPasswordVisible = false.obs;
  final otpError        = ''.obs;
  final contactError    = ''.obs;
  final passwordError   = ''.obs;
  final filledOtp       = ''.obs;

  // ── Role (carried from RoleView) ───────────────────────────────────────────
  final RxString _userRole = ((Get.arguments?['role'] ?? 'landlord') as String).obs;
  String get userRole => _userRole.value;
  bool get isLandlord => userRole == 'landlord';

  // ── Timer ──────────────────────────────────────────────────────────────────
  final timerSeconds    = 30.obs;
  final canResend       = false.obs;
  Timer? _timer;

  Color get primaryColor =>
      isLandlord ? const Color(0xFF1565C0) : const Color(0xFF15803D);

  Color get gradientEnd =>
      isLandlord ? const Color(0xFF1E88E5) : const Color(0xFF22C55E);

  // ── Password Login ────────────────────────────────────────────────────────
  Future<void> loginWithPassword() async {
    contactError.value = '';
    passwordError.value = '';
    final contact = contactController.text.trim();
    final password = passwordController.text.trim();

    bool hasError = false;
    if (contact.isEmpty) {
      contactError.value = 'Please enter your email or mobile number';
      hasError = true;
    }

    if (password.isEmpty) {
      passwordError.value = 'Please enter your password';
      hasError = true;
    }

    if (hasError) return;

    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2)); // simulate API
    isLoading.value = false;

    // Navigate to role-specific dashboard
    if (isLandlord) {
      Get.offAllNamed(Routes.LANDLORD_HOME, arguments: {'role': userRole});
    } else {
      Get.offAllNamed(Routes.TENANT_HOME, arguments: {'role': userRole});
    }
  }

  // ── Navigation ─────────────────────────────────────────────────────────────
  void goToSignup() {
    Get.toNamed(Routes.SIGNUP, arguments: {'role': userRole});
  }

  // ── Send OTP ───────────────────────────────────────────────────────────────
  Future<void> sendOtp() async {
    contactError.value = '';
    final contact = contactController.text.trim();

    if (contact.isEmpty) {
      contactError.value = 'Please enter your email or mobile number';
      return;
    }

    final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
    final phoneRegex = RegExp(r'^\d{10}$');
    if (!emailRegex.hasMatch(contact) && !phoneRegex.hasMatch(contact)) {
      contactError.value = 'Enter a valid email or 10-digit mobile number';
      return;
    }

    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1)); // simulate API
    isLoading.value = false;

    // Route to OTP page
    Get.toNamed(Routes.OTP, arguments: {'role': userRole});
    
    _startTimer();

    Future.delayed(const Duration(milliseconds: 100), () {
      if (otpFocusNodes.isNotEmpty) {
        otpFocusNodes[0].requestFocus();
      }
    });
  }

  // ── OTP field input handler ────────────────────────────────────────────────
  void onOtpChanged(String value, int index) {
    if (value.length == 1 && index < 3) {
      otpFocusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      otpFocusNodes[index - 1].requestFocus();
    }
    filledOtp.value =
        otpControllers.map((c) => c.text).join();
    otpError.value = '';
  }

  // ── Verify OTP ─────────────────────────────────────────────────────────────
  Future<void> verifyOtp() async {
    otpError.value = '';
    final otp = otpControllers.map((c) => c.text).join();

    if (otp.length < 4) {
      otpError.value = 'Please enter the 4-digit OTP';
      return;
    }

    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2)); // simulate verify
    isLoading.value = false;

    // Demo: accept "1234" as valid OTP
    if (otp == '1234') {
      _timer?.cancel();
      if (isLandlord) {
        Get.offAllNamed(Routes.LANDLORD_HOME, arguments: {'role': userRole});
      } else {
        Get.offAllNamed(Routes.TENANT_HOME, arguments: {'role': userRole});
      }
    } else {
      otpError.value = 'Invalid OTP. Please try again';
      for (var c in otpControllers) { c.clear(); }
      otpFocusNodes[0].requestFocus();
      filledOtp.value = '';
    }
  }

  // ── Resend OTP ─────────────────────────────────────────────────────────────
  Future<void> resendOtp() async {
    if (!canResend.value) return;
    isResending.value = true;
    for (var c in otpControllers) { c.clear(); }
    otpError.value = '';
    filledOtp.value = '';
    await Future.delayed(const Duration(seconds: 1));
    isResending.value = false;
    canResend.value = false;
    _startTimer();
    otpFocusNodes[0].requestFocus();
    Get.snackbar(
      'OTP Resent',
      'A new OTP has been sent',
      snackPosition: SnackPosition.TOP,
      backgroundColor: primaryColor,
      colorText: Colors.white,
      borderRadius: 12,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    );
  }

  // ── Edit contact ───────────────────────────────────────────────────────────
  void editContact() {
    isOtpSent.value = false;
    canResend.value = false;
    otpError.value = '';
    for (var c in otpControllers) { c.clear(); }
    filledOtp.value = '';
    _timer?.cancel();
  }

  // ── Timer helper ──────────────────────────────────────────────────────────
  void _startTimer() {
    timerSeconds.value = 30;
    canResend.value = false;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (timerSeconds.value > 0) {
        timerSeconds.value--;
      } else {
        canResend.value = true;
        t.cancel();
      }
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    contactController.dispose();
    passwordController.dispose();
    for (var c in otpControllers) { c.dispose(); }
    for (var f in otpFocusNodes) { f.dispose(); }
    super.onClose();
  }
}
