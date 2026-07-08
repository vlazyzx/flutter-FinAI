import 'package:mobile/features/transactions/data/datasources/transactions_remote_datasource.dart';
import 'package:mobile/features/transactions/data/models/transaction_model.dart';
import 'package:mobile/features/transactions/domain/repositories/transactions_repository.dart';

class TransactionsRepositoryImpl implements TransactionsRepository {
  TransactionsRepositoryImpl({TransactionsRemoteDatasource? remoteDatasource})
    : _remoteDatasource = remoteDatasource ?? TransactionsRemoteDatasource();

  final TransactionsRemoteDatasource _remoteDatasource;

  @override
  Future<List<TransactionModel>> getTransactions({
    int page = 1,
    int limit = 20,
    String type = 'all',
    String search = '',
  }) {
    return _remoteDatasource.getTransactions(
      page: page,
      limit: limit,
      type: type,
      search: search,
    );
  }

  @override
  Future<TransactionModel> getTransactionDetail(String transactionId) {
    return _remoteDatasource.getTransactionDetail(transactionId);
  }
}
