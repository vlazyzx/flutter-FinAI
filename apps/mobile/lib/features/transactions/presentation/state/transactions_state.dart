import 'package:mobile/features/transactions/data/models/transaction_model.dart';

class TransactionsState {
  const TransactionsState({
    required this.status,
    this.items = const [],
    this.message,
    this.searchQuery = '',
    this.selectedType = 'all',
    this.selectedTransaction,
  });

  final TransactionsStatus status;
  final List<TransactionModel> items;
  final String? message;
  final String searchQuery;
  final String selectedType;
  final TransactionModel? selectedTransaction;

  const TransactionsState.idle() : this(status: TransactionsStatus.idle);
  const TransactionsState.loading({
    String searchQuery = '',
    String selectedType = 'all',
  }) : this(
         status: TransactionsStatus.loading,
         searchQuery: searchQuery,
         selectedType: selectedType,
       );
  const TransactionsState.loaded(
    List<TransactionModel> items, {
    String searchQuery = '',
    String selectedType = 'all',
    TransactionModel? selectedTransaction,
  }) : this(
         status: TransactionsStatus.loaded,
         items: items,
         searchQuery: searchQuery,
         selectedType: selectedType,
         selectedTransaction: selectedTransaction,
       );
  const TransactionsState.error(
    String message, {
    String searchQuery = '',
    String selectedType = 'all',
  }) : this(
         status: TransactionsStatus.error,
         message: message,
         searchQuery: searchQuery,
         selectedType: selectedType,
       );
}

enum TransactionsStatus { idle, loading, loaded, error }
