import 'package:mobile/features/auth/domain/entities/auth_user.dart';
import 'package:mobile/features/dashboard/domain/entities/dashboard_summary.dart';
import 'package:mobile/features/transactions/data/models/transaction_model.dart';

abstract class DashboardRepository {
  Future<AuthUser> getCurrentUser();
  Future<DashboardSummary> getDashboardSummary();
  Future<List<TransactionModel>> getRecentTransactions({int limit = 5});
}
