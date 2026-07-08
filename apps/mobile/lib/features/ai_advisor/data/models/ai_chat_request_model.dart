class AiChatRequestModel {
  const AiChatRequestModel({
    required this.message,
    this.chatId,
  });

  final String message;
  final String? chatId;

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      if (chatId != null) 'chatId': chatId,
    };
  }
}
