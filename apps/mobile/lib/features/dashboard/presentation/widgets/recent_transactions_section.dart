import 'package:flutter/material.dart';
import 'package:mobile/features/dashboard/presentation/widgets/transaction_list_item.dart';
import 'package:mobile/features/transactions/data/models/transaction_model.dart';

class RecentTransactionsSection extends StatelessWidget {
  const RecentTransactionsSection({
    super.key,
    required this.transactions,
    required this.onViewAllTap,
    required this.onTransactionTap,
  });

  final List<TransactionModel> transactions;
  final VoidCallback onViewAllTap;
  final ValueChanged<TransactionModel> onTransactionTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recent Transactions',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF111C2D),
              ),
            ),
            TextButton(onPressed: onViewAllTap, child: const Text('View All')),
          ],
        ),
        const SizedBox(height: 16),
        if (transactions.isEmpty)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Text(
              'No transactions yet.',
              style: TextStyle(color: Color(0xFF727786)),
              textAlign: TextAlign.center,
            ),
          )
        else
          Column(
            children: transactions
                .map(
                  (transaction) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: TransactionListItem(
                      transaction: transaction,
                      onTap: () => onTransactionTap(transaction),
                    ),
                  ),
                )
                .toList(),
          ),
      ],
    );
  }
}
