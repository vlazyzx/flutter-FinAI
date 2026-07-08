class AiTransactionDraftModel {
  const AiTransactionDraftModel({
    required this.type,
    required this.amount,
    required this.currency,
    required this.merchant,
    required this.category,
    required this.transactionDate,
    required this.note,
  });

  final String type;
  final double amount;
  final String currency;
  final String? merchant;
  final String? category;
  final DateTime? transactionDate;
  final String? note;

  factory AiTransactionDraftModel.fromJson(Map<String, dynamic> json) {
    return AiTransactionDraftModel(
      type: json['type'] as String,
      amount: (json['amount'] as num).toDouble(),
      currency: json['currency'] as String,
      merchant: json['merchant'] as String?,
      category: json['category'] as String?,
      transactionDate: json['transactionDate'] != null
          ? DateTime.parse(json['transactionDate'] as String)
          : null,
      note: json['note'] as String?,
    );
  }
}
