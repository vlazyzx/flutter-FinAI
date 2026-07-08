import 'package:mobile/features/ai_advisor/data/models/ai_message_model.dart';
import 'package:mobile/features/ai_advisor/data/models/ai_transaction_draft_model.dart';

class AiAdvisorState {
  const AiAdvisorState({
    required this.messages,
    required this.isSending,
    required this.isLoadingHistory,
    required this.chatId,
    required this.currentDraft,
    this.message,
  });

  final List<AiMessageModel> messages;
  final bool isSending;
  final bool isLoadingHistory;
  final String? chatId;
  final AiTransactionDraftModel? currentDraft;
  final String? message;

  factory AiAdvisorState.initial() {
    return const AiAdvisorState(
      messages: [],
      isSending: false,
      isLoadingHistory: false,
      chatId: null,
      currentDraft: null,
    );
  }

  AiAdvisorState copyWith({
    List<AiMessageModel>? messages,
    bool? isSending,
    bool? isLoadingHistory,
    String? chatId,
    AiTransactionDraftModel? currentDraft,
    String? message,
    bool clearDraft = false,
    bool clearMessage = false,
  }) {
    return AiAdvisorState(
      messages: messages ?? this.messages,
      isSending: isSending ?? this.isSending,
      isLoadingHistory: isLoadingHistory ?? this.isLoadingHistory,
      chatId: chatId ?? this.chatId,
      currentDraft: clearDraft ? null : (currentDraft ?? this.currentDraft),
      message: clearMessage ? null : (message ?? this.message),
    );
  }
}
