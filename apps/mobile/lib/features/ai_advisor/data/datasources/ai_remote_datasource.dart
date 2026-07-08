import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mobile/core/config/api_endpoints.dart';
import 'package:mobile/core/errors/failures.dart';
import 'package:mobile/core/network/api_client.dart';
import 'package:mobile/core/storage/token_storage.dart';
import 'package:mobile/features/ai_advisor/data/models/ai_chat_request_model.dart';
import 'package:mobile/features/ai_advisor/data/models/ai_chat_response_model.dart';
import 'package:mobile/features/ai_advisor/data/models/create_transaction_from_ai_request_model.dart';
import 'package:mobile/features/transactions/data/models/transaction_model.dart';

class AiRemoteDatasource {
  AiRemoteDatasource({TokenStorage? tokenStorage})
    : _tokenStorage = tokenStorage ??
          const TokenStorage(FlutterSecureStorage());

  final TokenStorage _tokenStorage;

  Future<AiChatResponseModel> sendMessage(AiChatRequestModel request) async {
    final accessToken = await _tokenStorage.readAccessToken();
    final response = await ApiClient(accessToken: accessToken).post(
      ApiEndpoints.uri(ApiEndpoints.aiChat),
      body: request.toJson(),
    );

    final statusCode = response['statusCode'] as int;
    final body = response['body'] as Map<String, dynamic>;

    if (statusCode >= 400) {
      throw _mapFailure(body);
    }

    return AiChatResponseModel.fromJson(body);
  }

  Future<TransactionModel> saveDraftTransaction(
    CreateTransactionFromAiRequestModel request,
  ) async {
    final accessToken = await _tokenStorage.readAccessToken();
    final response = await ApiClient(accessToken: accessToken).post(
      ApiEndpoints.uri(ApiEndpoints.transactions),
      body: request.toJson(),
    );

    final statusCode = response['statusCode'] as int;
    final body = response['body'] as Map<String, dynamic>;

    if (statusCode >= 400) {
      throw _mapFailure(body);
    }

    return TransactionModel.fromJson(
      body['data']['transaction'] as Map<String, dynamic>,
    );
  }

  AppFailure _mapFailure(Map<String, dynamic> body) {
    final error = body['error'] as Map<String, dynamic>?;
    return AppFailure(
      body['message'] as String? ?? 'Request failed',
      code: error?['code'] as String?,
    );
  }
}
