class TransactionModel {
  const TransactionModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.currency,
    required this.type,
    required this.icon,
    this.note,
    this.transactionDate,
  });

  final String id;
  final String title;
  final String subtitle;
  final double amount;
  final String currency;
  final String type;
  final String icon;
  final String? note;
  final DateTime? transactionDate;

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
      note: json['note'] as String?,
      transactionDate: json['transactionDate'] != null
          ? DateTime.parse(json['transactionDate'] as String)
          : null,
    );
  }
}
