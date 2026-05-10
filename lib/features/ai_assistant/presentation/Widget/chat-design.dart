import 'package:flutter/material.dart';

import 'chat-model.dart';

class ChatBubbleWidget extends StatelessWidget {
  final ChatMessageModel message;

  const ChatBubbleWidget({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final bool isUser = message.isUser;

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: isUser
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 4, top: 10),
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * .78,
            ),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: isUser ? const Color(0xff58A8F4) : const Color(0xffE6E8DF),
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(32),
                topRight: const Radius.circular(32),
                bottomLeft: Radius.circular(isUser ? 32 : 8),
                bottomRight: Radius.circular(isUser ? 8 : 32),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (message.image != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      message.image!,
                      height: 160,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                if (message.image != null) const SizedBox(height: 14),

                Text(
                  message.message,
                  style: TextStyle(
                    color: isUser ? Colors.white : Colors.black87,
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                    height: 1.5,
                  ),
                ),

                if (message.suggestions != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: message.suggestions!
                          .map(
                            (e) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xffF3F4EC),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Text(
                                e,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.indigoAccent,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 6, right: 6),
            child: Text(
              isUser ? "You • 09:42 AM" : "Assistant • 09:41 AM",
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
