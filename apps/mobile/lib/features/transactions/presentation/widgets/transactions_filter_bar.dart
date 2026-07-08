import 'package:flutter/material.dart';

class TransactionsFilterBar extends StatelessWidget {
  const TransactionsFilterBar({
    super.key,
    required this.selectedType,
    required this.onSelected,
  });

  final String selectedType;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _FilterChip(
          label: 'All',
          value: 'all',
          selectedValue: selectedType,
          onSelected: onSelected,
        ),
        const SizedBox(width: 8),
        _FilterChip(
          label: 'Income',
          value: 'income',
          selectedValue: selectedType,
          onSelected: onSelected,
        ),
        const SizedBox(width: 8),
        _FilterChip(
          label: 'Expense',
          value: 'expense',
          selectedValue: selectedType,
          onSelected: onSelected,
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.value,
    required this.selectedValue,
    required this.onSelected,
  });

  final String label;
  final String value;
  final String selectedValue;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final isSelected = selectedValue == value;

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onSelected(value),
      selectedColor: const Color(0xFF0057C1).withValues(alpha: 0.12),
      labelStyle: TextStyle(
        color: isSelected ? const Color(0xFF0057C1) : const Color(0xFF727786),
        fontWeight: FontWeight.w600,
      ),
      side: BorderSide(
        color: isSelected ? const Color(0xFF0057C1) : const Color(0xFFC1C6D7),
      ),
      backgroundColor: Colors.white,
    );
  }
}
