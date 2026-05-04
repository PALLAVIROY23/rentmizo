import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../widgets.dart';
import 'controller.dart';

class PaymentsView extends GetView<PaymentsController> {
  const PaymentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }
        return SafeArea(child: _buildBody());
      }),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Next Payment Card ──
                Obx(() => NextPaymentCard(
                  amount: controller.nextPayment.value?.amount ?? 0,
                  dueDate: controller.nextPayment.value?.dueDate ?? DateTime.now(),
                  isPaying: controller.isPaying.value,
                  onPay: controller.payNow,
                )),

                const SizedBox(height: 24), // Increased gap for better breathing room

                // ── Stats Row ──
                Obx(() => Row(
                  children: [
                    StatCard(
                      icon: Icons.trending_up_rounded,
                      label: 'Paid YTD',
                      value: '\$${controller.paidYTD.toStringAsFixed(0)}',
                      iconColor: AppColors.primary,
                    ),
                    const SizedBox(width: 16),
                    StatCard(
                      icon: Icons.verified_rounded,
                      label: 'On-time rate',
                      value: '${controller.onTimeRate}%',
                      iconColor: AppColors.primary,
                    ),
                  ],
                )),

                const SizedBox(height: 32), // Clear separation between sections

                // ── Payment Methods ──
                SectionHeader(
                  title: 'Payment Methods',
                  actionLabel: '+ Add',
                  onAction: controller.addPaymentMethod,
                ),
                const SizedBox(height: 16),
                Obx(() => Column(
                  children: controller.paymentMethods
                      .map((m) => PaymentMethodTile(
                    method: m,
                    isSelected:
                    controller.selectedMethodId.value == m.id,
                    onTap: () => controller.selectMethod(m.id),
                  ))
                      .toList(),
                )),

                const SizedBox(height: 32), // Clear separation between sections

                // ── Payment History ──
                SectionHeader(
                  title: 'Payment History',
                  actionLabel: 'View All',
                  onAction: controller.viewAllHistory,
                ),
                const SizedBox(height: 16),
                Obx(() => Column(
                  children: controller.paymentHistory
                      .take(3)
                      .map((p) => PaymentHistoryTile(payment: p))
                      .toList(),
                )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
