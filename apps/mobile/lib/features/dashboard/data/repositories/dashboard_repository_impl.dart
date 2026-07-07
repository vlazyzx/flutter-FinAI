import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mobile/core/storage/token_storage.dart';
import 'package:mobile/features/auth/domain/entities/auth_user.dart';
import 'package:mobile/features/dashboard/data/datasources/dashboard_remote_datasource.dart';
import 'package:mobile/features/dashboard/domain/entities/dashboard_summary.dart';
import 'package:mobile/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:mobile/features/transactions/data/models/transaction_model.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  DashboardRepositoryImpl({
    DashboardRemoteDatasource? remoteDatasource,
    TokenStorage? tokenStorage,
  }) : _remoteDatasource =
           remoteDatasource ?? DashboardRemoteDatasource(tokenStorage: tokenStorage),
       _tokenStorage = tokenStorage ??
           const TokenStorage(FlutterSecureStorage());

  final DashboardRemoteDatasource _remoteDatasource;
  final TokenStorage _tokenStorage;

  @override
  Future<AuthUser> getCurrentUser() async {
    final user = await _remoteDatasource.getCurrentUser();
    return user.toEntity();
  }

  @override
  Future<DashboardSummary> getDashboardSummary() async {
    final summary = await _remoteDatasource.getDashboardSummary();
    return DashboardSummary(
      totalBalance: summary.totalBalance,
      currency: summary.currency,
      monthlyProfitPercent: summary.monthlyProfitPercent,
      activeAssetsCount: summary.activeAssetsCount,
      activeAssetsLabel: summary.activeAssetsLabel,
      insightTitle: summary.insightTitle,
      insightDescription: summary.insightDescription,
    );
  }

  @override
  Future<List<TransactionModel>> getRecentTransactions({int limit = 5}) {
    return _remoteDatasource.getRecentTransactions(limit: limit);
  }

  Future<bool> hasSession() async {
    final accessToken = await _tokenStorage.readAccessToken();
    return accessToken != null && accessToken.isNotEmpty;
  }
}
