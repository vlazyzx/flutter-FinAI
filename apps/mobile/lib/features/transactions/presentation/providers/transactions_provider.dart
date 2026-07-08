import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/features/transactions/data/repositories/transactions_repository_impl.dart';
import 'package:mobile/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:mobile/features/transactions/presentation/controllers/transactions_controller.dart';
import 'package:mobile/features/transactions/presentation/state/transactions_state.dart';

final transactionsRepositoryProvider = Provider<TransactionsRepository>((ref) {
  return TransactionsRepositoryImpl();
});

final transactionsControllerProvider =
    StateNotifierProvider<TransactionsController, TransactionsState>((ref) {
      return TransactionsController(ref.watch(transactionsRepositoryProvider));
    });
