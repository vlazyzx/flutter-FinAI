class AiMessageModel {
  const AiMessageModel({
    required this.role,
    required this.content,
    required this.timeLabel,
  });

  final String role;
  final String content;
  final String timeLabel;
}
