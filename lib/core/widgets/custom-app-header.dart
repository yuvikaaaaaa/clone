import 'package:flutter/material.dart';

class CustomAppHeader extends StatelessWidget {
  final String title;
  final String imagePath;
  final VoidCallback? onLanguageTap;
  final bool showLanguageToggle;

  const CustomAppHeader({
    super.key,
    required this.title,
    required this.imagePath,
    this.onLanguageTap,
    this.showLanguageToggle = false,
  });

  Widget buildLanguageToggle() {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFFDCE3D4),
        borderRadius: BorderRadius.circular(40),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// English Selected
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFF0A6B1F),
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Text(
              "English",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          const SizedBox(width: 18),

          /// Hindi
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              "हिंदी",
              style: TextStyle(
                color: Color(0xFF4F554A),
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          const SizedBox(width: 10),

          /// Language Icon
          const Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(
              Icons.translate_rounded,
              color: Color(0xFF0A6B1F),
              size: 28,
            ),
          ),
        ],
      ),
    );
  }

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
                  'https://i.pravatar.cc/150?img=5', // show the random avatar image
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

            if (showLanguageToggle) buildLanguageToggle(),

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
