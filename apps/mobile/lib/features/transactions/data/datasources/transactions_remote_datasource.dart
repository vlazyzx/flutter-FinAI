import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mobile/core/config/api_endpoints.dart';
import 'package:mobile/core/errors/failures.dart';
import 'package:mobile/core/network/api_client.dart';
import 'package:mobile/core/storage/token_storage.dart';
import 'package:mobile/features/transactions/data/models/transaction_model.dart';

class TransactionsRemoteDatasource {
  TransactionsRemoteDatasource({TokenStorage? tokenStorage})
    : _tokenStorage = tokenStorage ??
          const TokenStorage(FlutterSecureStorage());

  final TokenStorage _tokenStorage;

  Future<List<TransactionModel>> getTransactions({
    int page = 1,
    int limit = 20,
    String type = 'all',
    String search = '',
  }) async {
    final accessToken = await _tokenStorage.readAccessToken();
    final queryParams = <String, String>{
      'page': '$page',
      'limit': '$limit',
      if (type != 'all') 'type': type,
      if (search.trim().isNotEmpty) 'search': search.trim(),
    };

    final uri = Uri.parse('${ApiEndpoints.baseUrl}${ApiEndpoints.transactions}')
        .replace(queryParameters: queryParams);

    final response = await ApiClient(accessToken: accessToken).get(uri);

    final statusCode = response['statusCode'] as int;
    final body = response['body'] as Map<String, dynamic>;

    if (statusCode >= 400) {
      throw _mapFailure(body);
    }

    return (body['data']['items'] as List<dynamic>)
        .map((item) => TransactionModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<TransactionModel> getTransactionDetail(String transactionId) async {
    final accessToken = await _tokenStorage.readAccessToken();
    final response = await ApiClient(accessToken: accessToken).get(
      ApiEndpoints.uri('${ApiEndpoints.transactions}/$transactionId'),
    );

    final statusCode = response['statusCode'] as int;
    final body = response['body'] as Map<String, dynamic>;

    if (statusCode >= 400) {
      throw _mapFailure(body);
    }

    return TransactionModel.fromJson(body['data'] as Map<String, dynamic>);
  }

  AppFailure _mapFailure(Map<String, dynamic> body) {
    final error = body['error'] as Map<String, dynamic>?;
    return AppFailure(
      body['message'] as String? ?? 'Request failed',
      code: error?['code'] as String?,
    );
  }
}
