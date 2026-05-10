import 'package:flutter/material.dart';

class CustomAppHeader extends StatelessWidget {
  final String title;
  final String imagePath;
  final VoidCallback? onLanguageTap;

  const CustomAppHeader({
    super.key,
    required this.title,
    required this.imagePath,
    this.onLanguageTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: const BoxDecoration(
        color: Color(0xFFEEFCF3),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            // Profile Image
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFB6CDB3), width: 2),
              ),
              // Add network image support here if needed
              child: CircleAvatar(
                radius: 28,
                backgroundImage: NetworkImage(
                  'https://i.pravatar.cc/150?img=3',
                ),
                backgroundColor: Colors.transparent,
              ),
            ),

            const SizedBox(width: 16),

            // Title
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF065F46),
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.3,
                ),
              ),
            ),

            // Language Icon
            GestureDetector(
              onTap: onLanguageTap,
              child: const Icon(
                Icons.translate_rounded,
                color: Color(0xFF065F46),
                size: 34,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
