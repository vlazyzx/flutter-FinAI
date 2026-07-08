import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/core/errors/failures.dart';
import 'package:mobile/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:mobile/features/transactions/presentation/state/transactions_state.dart';

class TransactionsController extends StateNotifier<TransactionsState> {
  TransactionsController(this._repository) : super(const TransactionsState.idle());

  final TransactionsRepository _repository;

  Future<void> loadTransactions({int page = 1, int limit = 20}) async {
    state = TransactionsState.loading(
      searchQuery: state.searchQuery,
      selectedType: state.selectedType,
    );

    try {
      final items = await _repository.getTransactions(
        page: page,
        limit: limit,
        type: state.selectedType,
        search: state.searchQuery,
      );
      state = TransactionsState.loaded(
        items,
        searchQuery: state.searchQuery,
        selectedType: state.selectedType,
      );
    } on AppFailure catch (error) {
      state = TransactionsState.error(
        error.message,
        searchQuery: state.searchQuery,
        selectedType: state.selectedType,
      );
    } catch (error) {
      state = TransactionsState.error(
        error.toString(),
        searchQuery: state.searchQuery,
        selectedType: state.selectedType,
      );
    }
  }

  Future<void> searchTransactions(String query) async {
    state = TransactionsState.loading(
      searchQuery: query,
      selectedType: state.selectedType,
    );

    try {
      final items = await _repository.getTransactions(
        type: state.selectedType,
        search: query,
      );
      state = TransactionsState.loaded(
        items,
        searchQuery: query,
        selectedType: state.selectedType,
      );
    } on AppFailure catch (error) {
      state = TransactionsState.error(
        error.message,
        searchQuery: query,
        selectedType: state.selectedType,
      );
    } catch (error) {
      state = TransactionsState.error(
        error.toString(),
        searchQuery: query,
        selectedType: state.selectedType,
      );
    }
  }

  Future<void> filterByType(String type) async {
    state = TransactionsState.loading(
      searchQuery: state.searchQuery,
      selectedType: type,
    );

    try {
      final items = await _repository.getTransactions(
        type: type,
        search: state.searchQuery,
      );
      state = TransactionsState.loaded(
        items,
        searchQuery: state.searchQuery,
        selectedType: type,
      );
    } on AppFailure catch (error) {
      state = TransactionsState.error(
        error.message,
        searchQuery: state.searchQuery,
        selectedType: type,
      );
    } catch (error) {
      state = TransactionsState.error(
        error.toString(),
        searchQuery: state.searchQuery,
        selectedType: type,
      );
    }
  }

  Future<void> selectTransaction(String transactionId) async {
    try {
      final transaction = await _repository.getTransactionDetail(transactionId);
      state = TransactionsState.loaded(
        state.items,
        searchQuery: state.searchQuery,
        selectedType: state.selectedType,
        selectedTransaction: transaction,
      );
    } on AppFailure catch (error) {
      state = TransactionsState.error(
        error.message,
        searchQuery: state.searchQuery,
        selectedType: state.selectedType,
      );
    } catch (error) {
      state = TransactionsState.error(
        error.toString(),
        searchQuery: state.searchQuery,
        selectedType: state.selectedType,
      );
    }
  }

  Future<void> refreshTransactions() {
    return loadTransactions();
  }
}
