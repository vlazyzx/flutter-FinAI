import 'package:flutter/material.dart';
import 'package:mobile/features/transactions/data/models/transaction_model.dart';

class TransactionDetailPage extends StatelessWidget {
  const TransactionDetailPage({
    super.key,
    required this.transaction,
  });

  final TransactionModel transaction;

  @override
  Widget build(BuildContext context) {
    final amountColor = transaction.isIncome
        ? const Color(0xFF008735)
        : const Color(0xFF111C2D);
    final currencySymbol = transaction.currency == 'USD'
        ? r'$'
        : transaction.currency;

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9F9FF),
        title: const Text('Transaction Detail'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                transaction.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF111C2D),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                transaction.subtitle,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF727786),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                '$currencySymbol ${transaction.amount.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: amountColor,
                ),
              ),
              const SizedBox(height: 20),
              _DetailRow(label: 'Type', value: transaction.type),
              _DetailRow(label: 'Note', value: transaction.note ?? '-'),
              _DetailRow(
                label: 'Date',
                value: transaction.transactionDate?.toIso8601String() ?? '-',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          SizedBox(
            width: 72,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF727786),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF111C2D),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
