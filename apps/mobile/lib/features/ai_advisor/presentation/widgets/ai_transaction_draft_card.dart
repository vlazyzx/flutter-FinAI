import 'package:flutter/material.dart';

class AiTransactionDraftCard extends StatelessWidget {
  const AiTransactionDraftCard({
    super.key,
    required this.merchant,
    required this.category,
    required this.amount,
    required this.currency,
    required this.accountLabel,
    required this.dateLabel,
    required this.type,
    required this.onSaveTap,
    required this.onEditTap,
  });

  final String merchant;
  final String category;
  final double amount;
  final String currency;
  final String accountLabel;
  final String dateLabel;
  final String type;
  final VoidCallback onSaveTap;
  final VoidCallback onEditTap;

  @override
  Widget build(BuildContext context) {
    final amountPrefix = type == 'expense' ? '-' : '+';
    final amountColor = type == 'expense'
        ? const Color(0xFF111C2D)
        : const Color(0xFF008735);
    final currencySymbol = currency == 'USD' ? r'$' : currency;

    return Container(
      margin: const EdgeInsets.only(left: 40),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFC1C6D7).withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFF008735).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.restaurant_rounded, color: Color(0xFF008735)),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        merchant,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF111C2D),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        category,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF727786),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Text(
                '$amountPrefix$currencySymbol${amount.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: amountColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _MetaCard(
                  label: 'Account',
                  icon: Icons.credit_card_rounded,
                  value: accountLabel,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _MetaCard(
                  label: 'Date',
                  icon: Icons.calendar_today_rounded,
                  value: dateLabel,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: onSaveTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0057C1),
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: const Text('Save Transaction'),
                ),
              ),
              const SizedBox(width: 12),
              OutlinedButton(
                onPressed: onEditTap,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(84, 48),
                ),
                child: const Text('Edit'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetaCard extends StatelessWidget {
  const _MetaCard({
    required this.label,
    required this.icon,
    required this.value,
  });

  final String label;
  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F3FF),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFC1C6D7).withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: Color(0xFF727786)),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(icon, size: 14, color: const Color(0xFF414755)),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  value,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF111C2D),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
