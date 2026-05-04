
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final currentIndex = 0.obs;

  void onNavTap(int index) {
    currentIndex.value = index;
  }

  final List<BottomNavItem> navItems = [
    const BottomNavItem(
      icon: Icons.home_rounded,
      label: 'Home',
    ),
    const BottomNavItem(
      icon: Icons.payment_rounded,
      label: 'Payments',
    ),
    const BottomNavItem(
      icon: Icons.build_rounded,
      label: 'Maintenance',
    ),
    const BottomNavItem(
      icon: Icons.person_rounded,
      label: 'Profile',
    ),
  ];
}

class BottomNavItem {
  final IconData icon;
  final String label;

  const BottomNavItem({
    required this.icon,
    required this.label,
  });
}