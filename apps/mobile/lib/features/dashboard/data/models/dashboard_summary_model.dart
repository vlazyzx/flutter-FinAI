class DashboardSummaryModel {
  const DashboardSummaryModel({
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

  factory DashboardSummaryModel.fromJson(Map<String, dynamic> json) {
    return DashboardSummaryModel(
      totalBalance: (json['totalBalance'] as num).toDouble(),
      currency: json['currency'] as String,
      monthlyProfitPercent: (json['monthlyProfitPercent'] as num).toDouble(),
      activeAssetsCount: json['activeAssetsCount'] as int,
      activeAssetsLabel: json['activeAssetsLabel'] as String,
      insightTitle: json['insightTitle'] as String,
      insightDescription: json['insightDescription'] as String,
    );
  }
}
