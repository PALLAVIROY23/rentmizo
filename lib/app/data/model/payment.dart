
class PaymentModel {
  final String id;
  final double amount;
  final DateTime dueDate;
  final String status; // 'upcoming' | 'paid' | 'overdue'
  final String month;

  PaymentModel({
    required this.id,
    required this.amount,
    required this.dueDate,
    required this.status,
    required this.month,
  });
}

class PaymentMethodModel {
  final String id;
  final String type; // 'visa' | 'bank' | 'applePay'
  final String label;
  final String subtitle;
  final bool isDefault;

  PaymentMethodModel({
    required this.id,
    required this.type,
    required this.label,
    required this.subtitle,
    this.isDefault = false,
  });
}