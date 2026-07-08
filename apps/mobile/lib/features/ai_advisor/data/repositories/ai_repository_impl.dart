import 'package:mobile/features/ai_advisor/data/datasources/ai_remote_datasource.dart';
import 'package:mobile/features/ai_advisor/data/models/ai_chat_request_model.dart';
import 'package:mobile/features/ai_advisor/data/models/ai_chat_response_model.dart';
import 'package:mobile/features/ai_advisor/data/models/create_transaction_from_ai_request_model.dart';
import 'package:mobile/features/ai_advisor/domain/repositories/ai_repository.dart';
import 'package:mobile/features/transactions/data/models/transaction_model.dart';

class AiRepositoryImpl implements AiRepository {
  AiRepositoryImpl({AiRemoteDatasource? remoteDatasource})
    : _remoteDatasource = remoteDatasource ?? AiRemoteDatasource();

  final AiRemoteDatasource _remoteDatasource;

  @override
  Future<AiChatResponseModel> sendMessage(String message, {String? chatId}) {
    return _remoteDatasource.sendMessage(
      AiChatRequestModel(message: message, chatId: chatId),
    );
  }

  @override
  Future<TransactionModel> saveDraftTransaction(
    CreateTransactionFromAiRequestModel request,
  ) {
    return _remoteDatasource.saveDraftTransaction(request);
  }
}
