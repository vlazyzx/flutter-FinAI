import 'package:mobile/features/ai_advisor/data/models/ai_chat_response_model.dart';
import 'package:mobile/features/ai_advisor/data/models/create_transaction_from_ai_request_model.dart';
import 'package:mobile/features/transactions/data/models/transaction_model.dart';

abstract class AiRepository {
  Future<AiChatResponseModel> sendMessage(String message, {String? chatId});
  Future<TransactionModel> saveDraftTransaction(
    CreateTransactionFromAiRequestModel request,
  );
}
