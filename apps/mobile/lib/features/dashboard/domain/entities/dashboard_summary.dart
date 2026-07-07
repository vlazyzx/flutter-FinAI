class DashboardSummary {
  const DashboardSummary({
    required this.totalBalance,
    required this.currency,
    required this.monthlyProfitPercent,
    required this.activeAssetsCount,
    required this.activeAssetsLabel,
    required this.insightTitle,
    required this.insightDescription,
  });

  final double totalBalance;
  final String currency;
  final double monthlyProfitPercent;
  final int activeAssetsCount;
  final String activeAssetsLabel;
  final String insightTitle;
  final String insightDescription;
}
