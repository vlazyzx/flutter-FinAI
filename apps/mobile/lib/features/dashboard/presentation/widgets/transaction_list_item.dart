import 'package:flutter/material.dart';
import 'package:mobile/features/transactions/data/models/transaction_model.dart';

class TransactionListItem extends StatelessWidget {
  const TransactionListItem({
    super.key,
    required this.transaction,
    required this.onTap,
  });

  final TransactionModel transaction;
  final VoidCallback onTap;

  IconData _mapIcon(String icon) {
    switch (icon) {
      case 'payments':
        return Icons.payments_rounded;
      case 'receipt_long':
        return Icons.receipt_long_rounded;
      case 'coffee':
        return Icons.coffee_rounded;
      case 'directions_car':
        return Icons.directions_car_rounded;
      default:
        return Icons.account_balance_wallet_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final amountColor = transaction.isIncome
        ? const Color(0xFF008735)
        : const Color(0xFF111C2D);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFE7EEFF),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(_mapIcon(transaction.icon), color: const Color(0xFF0057C1)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    transaction.title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111C2D),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    transaction.subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF727786),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(
              '${transaction.currency == 'USD' ? r'$' : transaction.currency} ${transaction.amount.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: amountColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
