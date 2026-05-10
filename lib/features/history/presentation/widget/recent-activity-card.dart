import 'package:flutter/material.dart';

class RecentActivitiesCard extends StatelessWidget {
  const RecentActivitiesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(18),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFE8EDE0),
        borderRadius: BorderRadius.circular(42),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header
          const Text(
            'Recent Activities',
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              color: Color(0xFF121811),
            ),
          ),

          const SizedBox(height: 28),

          /// Activity Items
          const ActivityTile(
            icon: Icons.water_drop_rounded,
            iconBg: Color(0xFF4BA3F2),
            iconColor: Color(0xFF0A3E69),
            title: 'Irrigation:\nSouth Field',
            subtitle: '250L applied •\nAuto-Timer',
            trailingTop: '06:00',
            trailingBottom: 'AM\nToday',
          ),

          SizedBox(height: 22),

          const ActivityTile(
            icon: Icons.cloud_outlined,
            iconBg: Color(0xFF2E8B33),
            iconColor: Colors.white,
            title: 'Light\nRainfall',
            subtitle: 'Natural\nhydration •\n2mm',
            trailingTop: 'Yesterday',
            trailingBottom: '04:15 PM',
          ),

          SizedBox(height: 22),

          const ActivityTile(
            icon: Icons.build_rounded,
            iconBg: Color(0xFF8D6E63),
            iconColor: Colors.white,
            title: 'Sensor\nMaintenance',
            subtitle: 'Hub #4\ncalibrated',
            trailingTop: 'Jan\n24',
            trailingBottom: '09:30\nAM',
          ),
        ],
      ),
    );
  }
}

class ActivityTile extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String trailingTop;
  final String trailingBottom;

  const ActivityTile({
    super.key,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.trailingTop,
    required this.trailingBottom,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F6EF),
        borderRadius: BorderRadius.circular(34),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// Icon
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Icon(icon, color: iconColor, size: 34),
          ),

          const SizedBox(width: 22),

          /// Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 22,
                    height: 1.4,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A1F18),
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 17,
                    height: 1.5,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF4B524A),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 16),

          /// Trailing Time
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                trailingTop,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 18,
                  height: 1.4,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1A1F18),
                ),
              ),

              const SizedBox(height: 8),

              Text(
                trailingBottom,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.4,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF4B524A),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
