import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/core/errors/failures.dart';
import 'package:mobile/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:mobile/features/dashboard/presentation/state/dashboard_state.dart';

class DashboardController extends StateNotifier<DashboardState> {
  DashboardController(this._repository) : super(const DashboardState.idle());

  final DashboardRepository _repository;

  Future<void> loadDashboard() async {
    state = const DashboardState.loading();

    try {
      final user = await _repository.getCurrentUser();
      final summary = await _repository.getDashboardSummary();
      final transactions = await _repository.getRecentTransactions(limit: 5);

      state = DashboardState.loaded(
        user: user,
        summary: summary,
        transactions: transactions,
      );
    } on AppFailure catch (error) {
      state = DashboardState.error(error.message);
    } catch (error) {
      state = DashboardState.error(error.toString());
    }
  }

  Future<void> refreshDashboard() {
    return loadDashboard();
  }
}
