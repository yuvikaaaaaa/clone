/// ===============================
/// CHAT MODEL
/// ===============================

class ChatMessageModel {
  final String id;
  final String message;
  final bool isUser;
  final DateTime time;
  final String? image;
  final List<String>? suggestions;

  ChatMessageModel({
    required this.id,
    required this.message,
    required this.isUser,
    required this.time,
    this.image,
    this.suggestions,
  });
}
