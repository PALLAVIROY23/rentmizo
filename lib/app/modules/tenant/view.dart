import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../components/drawer.dart';
import '../maintenance/view.dart';
import '../messagelist/view.dart';
import '../payments/view.dart';
import 'controller.dart';
import '../home/widgets.dart';

class TenantView extends GetView<TenantController> {
  const TenantView({super.key});

  Color get primaryColor => const Color(0xFF15803D);
  Color get lightColor => const Color(0xFFE6F7F0);

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FD),
      extendBodyBehindAppBar: true,
      endDrawer: const AppDrawer(),
      appBar: AppBar(
        title: const Text(
          "Tenant Portal",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: const Icon(Icons.person_2_rounded, color: Colors.white),
        actions: [
          const Icon(Icons.notifications, color: Colors.white),
          const SizedBox(width: 10),
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu, color: Colors.white),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),
          const SizedBox(width: 10),
        ],
        backgroundColor: Colors.transparent, // important
        elevation: 0, // optional, for cleaner look
        flexibleSpace: Container(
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
        ),
      ),
      body: Obx(
        () => _pageForIndex(controller.currentIndex.value),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(72),
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF15803D), Color(0xFF22C55E)],
          ),
          boxShadow: [
            BoxShadow(
              color: primaryColor.withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.4), width: 1),
                  ),
                  child: const Icon(Icons.person_rounded, color: Colors.white, size: 22),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Tenant Portal',
                        style: TextStyle(fontSize: 15, color: Colors.white, fontWeight: FontWeight.w700, letterSpacing: 0.2),
                      ),
                    ],
                  ),
                ),
                _NotificationIcon(controller: controller, color: primaryColor),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 20, offset: const Offset(0, -4)),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(
                controller.navItems.length,
                (index) => _NavItem(
                  item: controller.navItems[index],
                  index: index,
                  isSelected: controller.currentIndex.value == index,
                  primaryColor: primaryColor,
                  onTap: controller.onNavTap,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _pageForIndex(int index) {
    switch (index) {
      case 0:
        return _TenantDashboard(primaryColor: primaryColor, lightColor: lightColor);
      case 1:
        return const PaymentsView();
      case 2:
        return const MaintenanceView();
      case 3:
        return const MessagelistView();
      default:
        return const SizedBox.shrink();
    }
  }
}

class _TenantDashboard extends StatelessWidget {
  final Color primaryColor;
  final Color lightColor;
  const _TenantDashboard({required this.primaryColor, required this.lightColor});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 100,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF15803D), Color(0xFFF6F8FD)],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _RentDueBanner(primaryColor: primaryColor),
                const SizedBox(height: 24),
                sectionTitle('My Overview'),
                const SizedBox(height: 12),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.4,
                  children: [
                    StatCard(value: '₹18K', label: 'Rent Due', icon: Icons.payment_rounded, color: primaryColor, light: lightColor),
                    StatCard(
                      value: '3',
                      label: 'Open Requests',
                      icon: Icons.build_rounded,
                      color: const Color(0xFFDC2626),
                      light: const Color(0xFFFEE2E2),
                      onTap: () => Get.find<TenantController>().onNavTap(2),
                    ),
                    const StatCard(value: '12', label: 'Days to Due Date', icon: Icons.calendar_today_rounded, color: Color(0xFFB45309), light: Color(0xFFFEF3C7)),
                    StatCard(
                      value: '2',
                      label: 'New Messages',
                      icon: Icons.chat_bubble_rounded,
                      color: const Color(0xFF1565C0),
                      light: const Color(0xFFE8F0FD),
                      onTap: () => Get.find<TenantController>().onNavTap(3),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                sectionTitle('Recent Activity'),
                const SizedBox(height: 12),
                ..._tenantActivities.map((a) => ActivityTile(activity: a, accent: primaryColor)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static const _tenantActivities = [
    Activity(icon: Icons.payment_rounded, title: 'Rent Paid', subtitle: 'April 2025 – ₹18,000', time: '1d ago', color: Color(0xFF15803D)),
    Activity(icon: Icons.build_rounded, title: 'Maintenance Updated', subtitle: 'Water heater issue – fixed', time: '3d ago', color: Color(0xFF1565C0)),
    Activity(icon: Icons.chat_bubble_rounded, title: 'Message from Landlord', subtitle: 'Regarding lease renewal', time: '5d ago', color: Color(0xFFB45309)),
    Activity(icon: Icons.description_rounded, title: 'Document Available', subtitle: 'Rent receipt – March', time: '1w ago', color: Color(0xFFDC2626)),
  ];
}

class _RentDueBanner extends StatelessWidget {
  final Color primaryColor;
  const _RentDueBanner({required this.primaryColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [primaryColor, primaryColor.withValues(alpha: 0.75)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: primaryColor.withValues(alpha: 0.3), blurRadius: 14, offset: const Offset(0, 5))],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Rent Due', style: TextStyle(fontSize: 12, color: Colors.white.withValues(alpha: 0.85))),
                const SizedBox(height: 4),
                const Text('₹18,000', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Colors.white)),
                const SizedBox(height: 4),
                Text('Due on 5 May 2025', style: TextStyle(fontSize: 11, color: Colors.white.withValues(alpha: 0.75))),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () => Get.find<TenantController>().onNavTap(1),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: primaryColor,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Pay Now', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}

class _NotificationIcon extends StatelessWidget {
  final TenantController controller;
  final Color color;
  const _NotificationIcon({required this.controller, required this.color});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => GestureDetector(
        onTap: controller.onNotificationTap,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.notifications_rounded, color: Colors.white, size: 22),
            ),
            if (controller.notifCount.value > 0)
              Positioned(
                top: -4,
                right: -4,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(color: const Color(0xFFEF4444), shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 1.5)),
                  child: Center(
                    child: Text('${controller.notifCount.value}', style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700)),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final BottomNavItem item;
  final int index;
  final bool isSelected;
  final Color primaryColor;
  final Function(int) onTap;

  const _NavItem({required this.item, required this.index, required this.isSelected, required this.primaryColor, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(horizontal: isSelected ? 16 : 12, vertical: 8),
        decoration: BoxDecoration(color: isSelected ? primaryColor.withValues(alpha: 0.1) : Colors.transparent, borderRadius: BorderRadius.circular(14)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(item.icon, size: 22, color: isSelected ? primaryColor : const Color(0xFF9CA3AF)),
            AnimatedSize(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              child: isSelected
                  ? Row(
                      children: [
                        const SizedBox(width: 6),
                        Text(item.label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: primaryColor)),
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}
