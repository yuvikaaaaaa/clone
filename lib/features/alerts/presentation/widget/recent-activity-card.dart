import 'package:flutter/material.dart';

class RecentActivityCard extends StatelessWidget {
  const RecentActivityCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xFFE7ECDD),
        borderRadius: BorderRadius.circular(42),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// Left Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                /// Header
                Row(
                  children: [
                    const Icon(
                      Icons.history,
                      size: 28,
                      color: Color(0xFF73786D),
                    ),

                    const SizedBox(width: 10),

                    const Text(
                      'RECENT ACTIVITY',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                        color: Color(0xFF73786D),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                /// Main Title
                const Text(
                  'System automated\nirrigation in Field B.',
                  style: TextStyle(
                    fontSize: 28,
                    height: 1.3,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF10170F),
                  ),
                ),

                const SizedBox(height: 18),

                /// Subtitle
                const Text(
                  'Optimal levels reached 2\nhours ago. Consumption:\n120L.',
                  style: TextStyle(
                    fontSize: 18,
                    height: 1.6,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF4C534A),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 20),

          /// Success Icon
          Container(
            width: 60,
            height: 60,
            decoration: const BoxDecoration(
              color: Color(0xFF2E8B33),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_rounded,
              color: Colors.white,
              size: 38,
            ),
          ),
        ],
      ),
    );
  }
}
