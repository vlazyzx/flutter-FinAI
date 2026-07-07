import 'package:mobile/features/auth/domain/entities/auth_user.dart';
import 'package:mobile/features/dashboard/domain/entities/dashboard_summary.dart';
import 'package:mobile/features/transactions/data/models/transaction_model.dart';

class DashboardState {
  const DashboardState({
    required this.status,
    this.user,
    this.summary,
    this.transactions = const [],
    this.message,
  });

  final DashboardStatus status;
  final AuthUser? user;
  final DashboardSummary? summary;
  final List<TransactionModel> transactions;
  final String? message;

  const DashboardState.idle() : this(status: DashboardStatus.idle);
  const DashboardState.loading() : this(status: DashboardStatus.loading);

  const DashboardState.loaded({
    required AuthUser user,
    required DashboardSummary summary,
    required List<TransactionModel> transactions,
  }) : this(
         status: DashboardStatus.loaded,
         user: user,
         summary: summary,
         transactions: transactions,
       );

  const DashboardState.error(String message)
    : this(status: DashboardStatus.error, message: message);
}

enum DashboardStatus { idle, loading, loaded, error }
