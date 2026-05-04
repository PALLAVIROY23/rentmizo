import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../payments/view.dart';
import 'controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tenant Portal"),
        leading: Icon(Icons.person),
        actions: [
          Icon(Icons.notification_add),
          Icon(Icons.menu),
        ],
      ),

      body: Obx(() => _pageForIndex(controller.currentIndex.value)),

      bottomNavigationBar: Obx(
            () => BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.onNavTap,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.payment),
              label: "Payment",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.build),
              label: "Maintenance",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.message),
              label: "Message",
            ),
          ],
        ),
      ),
    );
  }

  /// ✅ Gradient AppBar (Simple)
/*
  PreferredSizeWidget _buildGradientAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(60),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF15803D),
              Color(0xFF22C55E),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Row(
            children: [
              const SizedBox(width: 16),

              /// TITLE
              const Expanded(
                child: Text(
                  "Tenant Portal",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              /// NOTIFICATION ICON
               IconButton(
                 icon: const Icon(Icons.menu, color: Colors.white),
                               onPressed: () {},
                            ),
              IconButton(
                icon: const Icon(Icons.notifications, color: Colors.white),
                onPressed: () {},
              ),

              /// MENU ICON

            ],
          ),
        ),
      ),
    );
  }
*/

  /// PAGES
  Widget _pageForIndex(int index) {
    switch (index) {
      case 0:
        return const Center(child: Text("Home"));
      case 1:
        return const PaymentsView();
      case 2:
        return const Center(child: Text("Maintenance"));
      case 3:
        return const Center(child: Text("Message"));
      default:
        return const SizedBox();
    }
  }
}