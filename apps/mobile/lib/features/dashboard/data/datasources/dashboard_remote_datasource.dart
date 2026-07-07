import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mobile/core/config/api_endpoints.dart';
import 'package:mobile/core/errors/failures.dart';
import 'package:mobile/core/network/api_client.dart';
import 'package:mobile/core/storage/token_storage.dart';
import 'package:mobile/features/auth/data/models/auth_user_model.dart';
import 'package:mobile/features/dashboard/data/models/dashboard_summary_model.dart';
import 'package:mobile/features/transactions/data/models/transaction_model.dart';

class DashboardRemoteDatasource {
  DashboardRemoteDatasource({TokenStorage? tokenStorage})
    : _tokenStorage = tokenStorage ??
          const TokenStorage(FlutterSecureStorage());

  final TokenStorage _tokenStorage;

  Future<AuthUserModel> getCurrentUser() async {
    final accessToken = await _tokenStorage.readAccessToken();
    final response = await ApiClient(accessToken: accessToken).get(
      ApiEndpoints.uri(ApiEndpoints.me),
    );

    final statusCode = response['statusCode'] as int;
    final body = response['body'] as Map<String, dynamic>;

    if (statusCode >= 400) {
      throw _mapFailure(body);
    }

    return AuthUserModel.fromJson(body['data']['user'] as Map<String, dynamic>);
  }

  Future<DashboardSummaryModel> getDashboardSummary() async {
    final accessToken = await _tokenStorage.readAccessToken();
    final response = await ApiClient(accessToken: accessToken).get(
      ApiEndpoints.uri(ApiEndpoints.analyticsSummary),
    );

    final statusCode = response['statusCode'] as int;
    final body = response['body'] as Map<String, dynamic>;

    if (statusCode >= 400) {
      throw _mapFailure(body);
    }

    return DashboardSummaryModel.fromJson(
      body['data'] as Map<String, dynamic>,
    );
  }

  Future<List<TransactionModel>> getRecentTransactions({int limit = 5}) async {
    final accessToken = await _tokenStorage.readAccessToken();
    final uri = ApiEndpoints.uri('${ApiEndpoints.transactions}?limit=$limit');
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

  AppFailure _mapFailure(Map<String, dynamic> body) {
    final error = body['error'] as Map<String, dynamic>?;
    return AppFailure(
      body['message'] as String? ?? 'Request failed',
      code: error?['code'] as String?,
    );
  }
}
