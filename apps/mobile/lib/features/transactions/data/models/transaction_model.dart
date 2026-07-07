class TransactionModel {
  const TransactionModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.currency,
    required this.type,
    required this.icon,
  });

  final String id;
  final String title;
  final String subtitle;
  final double amount;
  final String currency;
  final String type;
  final String icon;

  bool get isIncome => type == 'income';

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      amount: (json['amount'] as num).toDouble(),
      currency: json['currency'] as String,
      type: json['type'] as String,
      icon: json['icon'] as String,
    );
  }
}
