import 'package:flutter/material.dart';
import 'package:mobile/features/dashboard/presentation/widgets/quick_actions_section.dart';
import 'package:mobile/features/dashboard/presentation/widgets/recent_transactions_section.dart';
import 'package:mobile/features/dashboard/presentation/widgets/smart_insights_card.dart';
import 'package:mobile/features/dashboard/presentation/widgets/total_balance_card.dart';
import 'package:mobile/features/transactions/data/models/transaction_model.dart';

class DashboardHomePage extends StatelessWidget {
  const DashboardHomePage({
    super.key,
    required this.balance,
    required this.currency,
    required this.monthlyProfitPercent,
    required this.activeAssetsLabel,
    required this.isBalanceVisible,
    required this.onToggleBalanceVisibility,
    required this.onIncomeTap,
    required this.onExpenseTap,
    required this.onScanTap,
    required this.onAiAdvisorTap,
    required this.onViewAnalysisTap,
    required this.insightTitle,
    required this.insightDescription,
    required this.transactions,
    required this.onViewAllTransactionsTap,
    required this.onTransactionTap,
  });

  final double balance;
  final String currency;
  final double monthlyProfitPercent;
  final String activeAssetsLabel;
  final bool isBalanceVisible;
  final VoidCallback onToggleBalanceVisibility;
  final VoidCallback onIncomeTap;
  final VoidCallback onExpenseTap;
  final VoidCallback onScanTap;
  final VoidCallback onAiAdvisorTap;
  final VoidCallback onViewAnalysisTap;
  final String insightTitle;
  final String insightDescription;
  final List<TransactionModel> transactions;
  final VoidCallback onViewAllTransactionsTap;
  final ValueChanged<TransactionModel> onTransactionTap;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TotalBalanceCard(
            balance: balance,
            currency: currency,
            monthlyProfitPercent: monthlyProfitPercent,
            activeAssetsLabel: activeAssetsLabel,
            isBalanceVisible: isBalanceVisible,
            onToggleVisibility: onToggleBalanceVisibility,
          ),
          const SizedBox(height: 24),
          QuickActionsSection(
            onIncomeTap: onIncomeTap,
            onExpenseTap: onExpenseTap,
            onScanTap: onScanTap,
            onAiAdvisorTap: onAiAdvisorTap,
          ),
          const SizedBox(height: 24),
          SmartInsightsCard(
            title: insightTitle,
            description: insightDescription,
            onViewAnalysisTap: onViewAnalysisTap,
          ),
          const SizedBox(height: 24),
          RecentTransactionsSection(
            transactions: transactions,
            onViewAllTap: onViewAllTransactionsTap,
            onTransactionTap: onTransactionTap,
          ),
        ],
      ),
    );
  }
}
