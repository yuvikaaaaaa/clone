import 'package:isar/isar.dart';

part 'chat_message_model.g.dart';

@Collection()
class ChatMessageModel {
  Id id = Isar.autoIncrement;

  late String text;
  late bool isUser;
  late DateTime timestamp;

  ChatMessageModel({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });

  factory ChatMessageModel.dummy() {
    return ChatMessageModel(
      text:
          'नमस्ते! 👋 मैं आपका खेती सहायक हूँ। आपके खेत के बारे में कोई भी सवाल पूछें।',
      isUser: false,
      timestamp: DateTime.now(),
    );
  }
}
