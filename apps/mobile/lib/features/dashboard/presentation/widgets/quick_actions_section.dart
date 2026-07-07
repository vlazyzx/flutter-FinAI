import 'package:flutter/material.dart';
import 'package:mobile/features/dashboard/presentation/widgets/quick_action_item.dart';

class QuickActionsSection extends StatelessWidget {
  const QuickActionsSection({
    super.key,
    required this.onIncomeTap,
    required this.onExpenseTap,
    required this.onScanTap,
    required this.onAiAdvisorTap,
  });

  final VoidCallback onIncomeTap;
  final VoidCallback onExpenseTap;
  final VoidCallback onScanTap;
  final VoidCallback onAiAdvisorTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        QuickActionItem(
          label: 'Income',
          icon: Icons.south_west_rounded,
          backgroundColor: const Color(0xFF006EF1),
          foregroundColor: Colors.white,
          onTap: onIncomeTap,
        ),
        QuickActionItem(
          label: 'Expense',
          icon: Icons.north_east_rounded,
          backgroundColor: const Color(0xFFDEE8FF),
          foregroundColor: const Color(0xFF0057C1),
          onTap: onExpenseTap,
        ),
        QuickActionItem(
          label: 'Scan',
          icon: Icons.qr_code_scanner_rounded,
          backgroundColor: const Color(0xFFDEE8FF),
          foregroundColor: const Color(0xFF0057C1),
          onTap: onScanTap,
        ),
        QuickActionItem(
          label: 'AI Advisor',
          icon: Icons.psychology_rounded,
          backgroundColor: const Color(0xFF008735),
          foregroundColor: Colors.white,
          onTap: onAiAdvisorTap,
        ),
      ],
    );
  }
}
