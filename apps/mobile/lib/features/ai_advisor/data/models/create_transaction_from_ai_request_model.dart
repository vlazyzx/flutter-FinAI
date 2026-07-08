import 'package:mobile/features/ai_advisor/data/models/ai_transaction_draft_model.dart';

class CreateTransactionFromAiRequestModel {
  const CreateTransactionFromAiRequestModel({
    required this.type,
    required this.amount,
    required this.currency,
    required this.transactionDate,
    required this.createdBy,
    this.merchant,
    this.category,
    this.note,
  });

  final String type;
  final double amount;
  final String currency;
  final DateTime transactionDate;
  final String createdBy;
  final String? merchant;
  final String? category;
  final String? note;

  factory CreateTransactionFromAiRequestModel.fromDraft(
    AiTransactionDraftModel draft,
  ) {
    return CreateTransactionFromAiRequestModel(
      type: draft.type,
      amount: draft.amount,
      currency: draft.currency,
      transactionDate: draft.transactionDate ?? DateTime.now(),
      createdBy: 'ai',
      merchant: draft.merchant,
      category: draft.category,
      note: draft.note,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'amount': amount,
      'currency': currency,
      'merchant': merchant,
      'category': category,
      'transactionDate': transactionDate.toIso8601String(),
      'note': note,
      'createdBy': createdBy,
    };
  }
}
