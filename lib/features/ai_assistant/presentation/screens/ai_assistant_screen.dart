import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class Message {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  Message({required this.text, required this.isUser, required this.timestamp});
}

class AIAssistantScreen extends StatefulWidget {
  const AIAssistantScreen({super.key});

  @override
  State<AIAssistantScreen> createState() => _AIAssistantScreenState();
}

class _AIAssistantScreenState extends State<AIAssistantScreen> {
  late TextEditingController _controller;
  final List<Message> messages = [];
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    // Add welcome message
    messages.add(
      Message(
        text:
            'नमस्ते! 👋 मैं आपका खेती सहायक हूँ। आपके खेत के बारे में कोई भी सवाल पूछें।',
        isUser: false,
        timestamp: DateTime.now(),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage(String text) {
    if (text.isEmpty) return;

    setState(() {
      messages.add(
        Message(text: text, isUser: true, timestamp: DateTime.now()),
      );
    });

    _controller.clear();
    _scrollToBottom();

    // Simulate AI response
    Future.delayed(const Duration(milliseconds: 1000), () {
      setState(() {
        messages.add(
          Message(
            text: _getAIResponse(text),
            isUser: false,
            timestamp: DateTime.now(),
          ),
        );
      });
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  String _getAIResponse(String userMessage) {
    final lowerMessage = userMessage.toLowerCase();

    if (lowerMessage.contains('moisture') || lowerMessage.contains('सूखा')) {
      return '🌾 आपकी मिट्टी की नमी 65% है, जो आदर्श है। सिंचाई की अभी आवश्यकता नहीं है।';
    } else if (lowerMessage.contains('water') ||
        lowerMessage.contains('पानी')) {
      return '💧 आपके टैंक में 3900 लीटर पानी है। इस गति से आप 4-5 घंटे तक सिंचाई कर सकते हैं।';
    } else if (lowerMessage.contains('fertilizer') ||
        lowerMessage.contains('खाद')) {
      return '🌾 चावल के लिए यूरिया 50 किग्रा/हेक्टेयर की सिफारिश दी जाती है।';
    } else if (lowerMessage.contains('weather') ||
        lowerMessage.contains('मौसम')) {
      return '☀️ अगली 3 दिनों में कोई वर्षा की संभावना नहीं है। सिंचाई जारी रखें।';
    }
    return '✓ आपका सुझाव सहेज दिया गया है। अपने क्षेत्र के विशेषज्ञ से परामर्श लें।';
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.tertiaryDark,
              border: Border(
                bottom: BorderSide(
                  color: AppColors.primaryDark.withOpacity(0.2),
                ),
              ),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: AppColors.primaryDark,
                  child: Text('🤖', style: TextStyle(fontSize: 24)),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'JalKrishi AI',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Always online to help 🟢',
                      style: TextStyle(
                        color: AppColors.tertiaryDark,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Messages
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final message = messages[index];
                return _buildMessageBubble(message);
              },
            ),
          ),

          // Suggested Queries
          if (messages.length == 1)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  const Text(
                    'Quick Questions',
                    style: TextStyle(
                      color: AppColors.tertiaryDark,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(child: _buildSuggestedButton('💧 Water Status')),
                      const SizedBox(width: 8),
                      Expanded(child: _buildSuggestedButton('🌾 Crop Tips')),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(child: _buildSuggestedButton('⚠️ Alerts')),
                      const SizedBox(width: 8),
                      Expanded(child: _buildSuggestedButton('📊 History')),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),

          // Input Field
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.tertiaryDark,
              border: Border(
                top: BorderSide(color: AppColors.primaryDark.withOpacity(0.2)),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Ask something... 💬',
                      hintStyle: TextStyle(color: AppColors.tertiaryDark),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide(
                          color: AppColors.primaryDark.withOpacity(0.3),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: const BorderSide(
                          color: AppColors.tertiaryDark,
                          width: 2,
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    maxLines: null,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primaryDark,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryDark.withOpacity(0.4),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: () => _sendMessage(_controller.text),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(Message message) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Align(
        alignment: message.isUser
            ? Alignment.centerRight
            : Alignment.centerLeft,
        child: Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.75,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: message.isUser
                ? AppColors.primaryDark
                : AppColors.tertiaryDark,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(16),
              topRight: const Radius.circular(16),
              bottomLeft: Radius.circular(message.isUser ? 16 : 0),
              bottomRight: Radius.circular(message.isUser ? 0 : 16),
            ),
            border: message.isUser
                ? null
                : Border.all(
                    color: AppColors.tertiaryDark.withOpacity(0.3),
                    width: 1,
                  ),
          ),
          child: Text(
            message.text,
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
        ),
      ),
    );
  }

  Widget _buildSuggestedButton(String text) {
    return GestureDetector(
      onTap: () => _sendMessage(text),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        decoration: BoxDecoration(
          color: AppColors.tertiaryDark,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.primaryDark.withOpacity(0.3)),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
