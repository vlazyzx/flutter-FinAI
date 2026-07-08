import 'package:mobile/features/transactions/data/models/transaction_model.dart';

abstract class TransactionsRepository {
  Future<List<TransactionModel>> getTransactions({
    int page = 1,
    int limit = 20,
    String type = 'all',
    String search = '',
  });

  Future<TransactionModel> getTransactionDetail(String transactionId);
}
