import 'package:flutter/material.dart';
import 'package:jalkrishi_ai/core/theme/image.dart';

import '../../../../core/widgets/adaptive_scaffold.dart';
import '../Widget/chat-design.dart';
import '../Widget/chat-model.dart';
import '../Widget/input-text.dart';

class JalKrishiChatScreen extends StatefulWidget {
  const JalKrishiChatScreen({super.key});

  @override
  State<JalKrishiChatScreen> createState() => _JalKrishiChatScreenState();
}

class _JalKrishiChatScreenState extends State<JalKrishiChatScreen> {
  final TextEditingController _controller = TextEditingController();

  final List<ChatMessageModel> messages = [
    ChatMessageModel(
      id: "1",
      message:
          "Hello Ram. Your soil moisture is at 12%. It is very dry.\nShould I start watering now?",
      isUser: false,
      time: DateTime.now(),
    ),
    ChatMessageModel(
      id: "2",
      message: "Wait, is it going to rain today?",
      isUser: true,
      time: DateTime.now(),
    ),
    ChatMessageModel(
      id: "3",
      message:
          "Yes, there is a 70% chance of rain around 4:00 PM. We should wait to save water.",
      isUser: false,
      time: DateTime.now(),
    ),
    ChatMessageModel(
      id: "4",
      message: "Satellite imagery shows clouds moving in from the West",
      isUser: false,
      image: AppImages.beautifulRainbowNature,
      suggestions: ["When should I water?", "Is soil dry?"],
      time: DateTime.now(),
    ),
  ];

  void sendMessage() {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      messages.add(
        ChatMessageModel(
          id: DateTime.now().toString(),
          message: _controller.text,
          isUser: true,
          time: DateTime.now(),
        ),
      );
    });

    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      currentIndex: 2,
      showAppHeader: true,
      title: "JalKrishi AI",

      body: Column(
        children: [
          /// TOP STATUS CARD
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(34),
              gradient: const LinearGradient(
                colors: [Color(0xff0D6B14), Color(0xff2E8B38)],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.12),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Current Soil Status",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      SizedBox(height: 8),

                      Text(
                        "DRY",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 38,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  height: 62,
                  width: 62,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.water_drop_outlined,
                    color: Colors.white70,
                    size: 34,
                  ),
                ),
              ],
            ),
          ),

          /// CHAT LIST
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return ChatBubbleWidget(message: messages[index]);
              },
            ),
          ),

          /// INPUT
          ChatInputWidget(controller: _controller, onSend: sendMessage),
        ],
      ),
    );
  }
}
