import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes/app_pages.dart';

class RoleController extends GetxController {
  // Observable for selected role
  final selectedRole = ''.obs;

  // Called when user taps a role card
  void onRoleSelected(String role) {
    selectedRole.value = role;

    if (role == 'tenant') {
      // Navigate to Login Page first
      Get.toNamed(Routes.LOGIN, arguments: {'role': 'tenant'});
      Get.snackbar(
        'Welcome, Tenant!',
        'Please login to access your rental portal.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF15803D),
        colorText: const Color(0xFFFFFFFF),
        borderRadius: 12,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
        icon: const Icon(Icons.people_alt_rounded, color: Color(0xFFFFFFFF)),
      );
    }
  }
}
