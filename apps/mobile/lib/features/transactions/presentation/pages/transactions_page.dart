import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/features/dashboard/presentation/widgets/transaction_list_item.dart';
import 'package:mobile/features/transactions/presentation/pages/transaction_detail_page.dart';
import 'package:mobile/features/transactions/presentation/providers/transactions_provider.dart';
import 'package:mobile/features/transactions/presentation/state/transactions_state.dart';
import 'package:mobile/features/transactions/presentation/widgets/transactions_filter_bar.dart';
import 'package:mobile/features/transactions/presentation/widgets/transactions_search_bar.dart';

class TransactionsPage extends ConsumerStatefulWidget {
  const TransactionsPage({super.key});

  @override
  ConsumerState<TransactionsPage> createState() => _TransactionsPageState();
}

class _TransactionsPageState extends ConsumerState<TransactionsPage> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(transactionsControllerProvider.notifier).loadTransactions();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(transactionsControllerProvider);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
      child: Column(
        children: [
          TransactionsSearchBar(
            controller: _searchController,
            onSubmitted: (query) {
              ref.read(transactionsControllerProvider.notifier).searchTransactions(query);
            },
          ),
          const SizedBox(height: 12),
          TransactionsFilterBar(
            selectedType: state.selectedType,
            onSelected: (type) {
              ref.read(transactionsControllerProvider.notifier).filterByType(type);
            },
          ),
          const SizedBox(height: 16),
          Expanded(child: _buildContent(state)),
        ],
      ),
    );
  }

  Widget _buildContent(TransactionsState state) {
    if (state.status == TransactionsStatus.loading ||
        state.status == TransactionsStatus.idle) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == TransactionsStatus.error) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                state.message ?? 'Failed to load transactions',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  ref.read(transactionsControllerProvider.notifier).loadTransactions();
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (state.items.isEmpty) {
      return const Center(
        child: Text(
          'No transactions found.',
          style: TextStyle(color: Color(0xFF727786)),
        ),
      );
    }

    return ListView.separated(
      itemCount: state.items.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final transaction = state.items[index];
        return TransactionListItem(
          transaction: transaction,
            onTap: () async {
              final navigator = Navigator.of(context);

              await ref
                  .read(transactionsControllerProvider.notifier)
                  .selectTransaction(transaction.id);

              if (!mounted) {
                return;
              }

              final selected = ref.read(transactionsControllerProvider).selectedTransaction;
              if (selected == null) {
                return;
              }

              navigator.push(
                MaterialPageRoute<void>(
                  builder: (_) => TransactionDetailPage(transaction: selected),
                ),
              );
            },

        );
      },
    );
  }
}
