import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TenantController extends GetxController {
  final currentIndex = 0.obs;
  final notifCount = 2.obs;

  void onNavTap(int index) => currentIndex.value = index;

  final List<BottomNavItem> navItems = [
    const BottomNavItem(icon: Icons.home_rounded, label: 'Home'),
    const BottomNavItem(icon: Icons.payment_rounded, label: 'Payments'),
    const BottomNavItem(icon: Icons.build_rounded, label: 'Maintenance'),
    const BottomNavItem(icon: Icons.chat_bubble_rounded, label: 'Messages'),
  ];

  void onNotificationTap() {
    Get.snackbar(
      'Notifications',
      'You have ${notifCount.value} new notifications',
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color(0xFF15803D),
      colorText: Colors.white,
      borderRadius: 12,
      margin: const EdgeInsets.all(16),
    );
  }
}

class BottomNavItem {
  final IconData icon;
  final String label;
  const BottomNavItem({required this.icon, required this.label});
}
