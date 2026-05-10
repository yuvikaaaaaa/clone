import 'package:flutter/material.dart';

class UpcomingRotationsCard extends StatelessWidget {
  const UpcomingRotationsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TITLE
          const Text(
            'Upcoming Rotations',
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              color: Color(0xFF101410),
            ),
          ),

          const SizedBox(height: 28),

          /// FIRST CARD
          _buildRotationCard(
            icon: Icons.grass_rounded,
            iconColor: const Color(0xFF0C6B1F),
            title: 'North\nMeadow -\nZone 4',
            duration: '45 minutes',
            day: 'Tomorrow',
            time: '05:00 AM',
            isPrimary: true,
          ),

          const SizedBox(height: 22),

          /// SECOND CARD
          _buildRotationCard(
            icon: Icons.water_drop_outlined,
            iconColor: const Color(0xFF7CA7C7),
            title: 'West Orchard -\nZone 1',
            duration: '20 minutes',
            day: 'Wed',
            time: '06:30\nPM',
            isPrimary: false,
          ),
        ],
      ),
    );
  }

  Widget _buildRotationCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String duration,
    required String day,
    required String time,
    required bool isPrimary,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFE8ECE0),
        borderRadius: BorderRadius.circular(40),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// ICON
          Container(
            width: 64,
            height: 128,
            decoration: BoxDecoration(
              color: const Color(0xFFDCE2D3),
              borderRadius: BorderRadius.circular(32),
            ),
            child: Icon(icon, color: iconColor, size: 34),
          ),

          const SizedBox(width: 20),

          /// FULL TEXT AREA
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// LEFT TEXT
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 26,
                          height: 1.15,
                          fontWeight: FontWeight.w800,
                          color: isPrimary
                              ? const Color(0xFF101410)
                              : const Color(0xFF6F756B),
                        ),
                      ),

                      const SizedBox(height: 14),

                      Text(
                        'Duration: $duration',
                        style: TextStyle(
                          fontSize: 18,
                          height: 1.3,
                          fontWeight: FontWeight.w500,
                          color: isPrimary
                              ? const Color(0xFF4C5348)
                              : const Color(0xFF8A8F87),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 16),

                /// RIGHT TEXT
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        day,
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: isPrimary ? 30 : 28,
                          height: 1,
                          fontWeight: FontWeight.w800,
                          color: isPrimary
                              ? const Color(0xFF2E7D32)
                              : const Color(0xFF7B8178),
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        time,
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 18,
                          height: 1.3,
                          fontWeight: FontWeight.w500,
                          color: isPrimary
                              ? const Color(0xFF4C5348)
                              : const Color(0xFF8A8F87),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
