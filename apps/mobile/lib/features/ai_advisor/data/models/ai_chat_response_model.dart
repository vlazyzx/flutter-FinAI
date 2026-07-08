import 'package:mobile/features/ai_advisor/data/models/ai_insight_model.dart';
import 'package:mobile/features/ai_advisor/data/models/ai_transaction_draft_model.dart';

class AiChatResponseModel {
  const AiChatResponseModel({
    required this.chatId,
    required this.assistantMessage,
    required this.transactionDraft,
    required this.insight,
  });

  final String chatId;
  final String assistantMessage;
  final AiTransactionDraftModel? transactionDraft;
  final AiInsightModel? insight;

  factory AiChatResponseModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>;

    return AiChatResponseModel(
      chatId: data['chatId'] as String,
      assistantMessage: data['assistantMessage'] as String,
      transactionDraft: data['transactionDraft'] != null
          ? AiTransactionDraftModel.fromJson(
              data['transactionDraft'] as Map<String, dynamic>,
            )
          : null,
      insight: data['insight'] != null
          ? AiInsightModel.fromJson(data['insight'] as Map<String, dynamic>)
          : null,
    );
  }
}
