class AiInsightModel {
  const AiInsightModel({
    required this.title,
    required this.description,
    required this.severity,
  });

  final String title;
  final String description;
  final String severity;

  factory AiInsightModel.fromJson(Map<String, dynamic> json) {
    return AiInsightModel(
      title: json['title'] as String,
      description: json['description'] as String,
      severity: json['severity'] as String,
    );
  }
}
