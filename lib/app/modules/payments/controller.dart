
import 'package:get/get.dart';
import '../../data/model/payment.dart';

class PaymentsController extends GetxController {
  // ── Observables ──────────────────────────
  final isLoading = false.obs;
  final isPaying = false.obs;
  final selectedMethodId = 'visa_4242'.obs;

  final nextPayment = Rxn<PaymentModel>();
  final paymentMethods = <PaymentMethodModel>[].obs;
  final paymentHistory = <PaymentModel>[].obs;

  // ── Computed / getters ───────────────────
  double get paidYTD => paymentHistory
      .where((p) => p.status == 'paid')
      .fold(0, (sum, p) => sum + p.amount);

  int get onTimeRate {
    if (paymentHistory.isEmpty) return 100;
    final paid = paymentHistory.where((p) => p.status == 'paid').length;
    return ((paid / paymentHistory.length) * 100).round();
  }

  PaymentMethodModel? get selectedMethod =>
      paymentMethods.firstWhereOrNull((m) => m.id == selectedMethodId.value);

  // ── Lifecycle ────────────────────────────
  @override
  void onInit() {
    super.onInit();
    _loadData();
  }

  // ── Private helpers ──────────────────────
  void _loadData() {
    isLoading.value = true;

    // Simulated data – replace with API calls
    nextPayment.value = PaymentModel(
      id: 'PAY-130',
      amount: 2800.00,
      dueDate: DateTime(2025, 12, 1),
      status: 'upcoming',
      month: 'December 2025',
    );

    paymentMethods.assignAll([
      PaymentMethodModel(
        id: 'visa_4242',
        type: 'visa',
        label: 'Visa •••• 4242',
        subtitle: 'Expires 08/27',
        isDefault: true,
      ),
      PaymentMethodModel(
        id: 'chase_8821',
        type: 'bank',
        label: 'Chase Bank •••• 8821',
        subtitle: 'Checking account',
      ),
      PaymentMethodModel(
        id: 'apple_pay',
        type: 'applePay',
        label: 'Apple Pay',
        subtitle: 'Linked to iPhone',
      ),
    ]);

    paymentHistory.assignAll([
      PaymentModel(
        id: 'PAY-129',
        amount: 2800.00,
        dueDate: DateTime(2025, 11, 1),
        status: 'paid',
        month: 'November 2025',
      ),
      PaymentModel(
        id: 'PAY-128',
        amount: 2800.00,
        dueDate: DateTime(2025, 10, 1),
        status: 'paid',
        month: 'October 2025',
      ),
      PaymentModel(
        id: 'PAY-127',
        amount: 2800.00,
        dueDate: DateTime(2025, 9, 1),
        status: 'paid',
        month: 'September 2025',
      ),
    ]);

    isLoading.value = false;
  }

  // ── Public actions ───────────────────────
  void selectMethod(String id) => selectedMethodId.value = id;

  Future<void> payNow() async {
    if (nextPayment.value == null) return;
    isPaying.value = true;

    await Future.delayed(const Duration(seconds: 2)); // simulate API

    // Move current payment to history
    final paid = PaymentModel(
      id: nextPayment.value!.id,
      amount: nextPayment.value!.amount,
      dueDate: nextPayment.value!.dueDate,
      status: 'paid',
      month: nextPayment.value!.month,
    );
    paymentHistory.insert(0, paid);

    // Set next month
    final next = nextPayment.value!.dueDate;
    nextPayment.value = PaymentModel(
      id: 'PAY-131',
      amount: 2800.00,
      dueDate: DateTime(next.year, next.month + 1, 1),
      status: 'upcoming',
      month: 'January 2026',
    );

    isPaying.value = false;
    Get.snackbar(
      'Payment Successful 🎉',
      'Your rent of \$2,800 has been paid.',
      snackPosition: SnackPosition.TOP,
    );
  }

  void addPaymentMethod() => Get.toNamed('/add-payment-method');

  void viewAllHistory() => Get.toNamed('/payment-history');
}