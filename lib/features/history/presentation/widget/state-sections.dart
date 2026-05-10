import 'package:flutter/material.dart';

class DashboardStatsSection extends StatelessWidget {
  const DashboardStatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        StatsCard(
          icon: Icons.water_drop_outlined,
          iconColor: Color(0xFF005F99),
          title: 'TOTAL WATER',
          titleColor: Color(0xFF005F99),
          value: '1,420',
          unit: 'Liters',
          subtitle: 'Active since Monday',
          shadowColor: Color(0x22005F99),
        ),

        SizedBox(height: 28),

        StatsCard(
          icon: Icons.eco_outlined,
          iconColor: Color(0xFF0C6B20),
          title: 'GROWTH SCORE',
          titleColor: Color(0xFF0C6B20),
          value: '94',
          unit: '%',
          subtitle: '+3% from last week',
          shadowColor: Color(0x220C6B20),
        ),

        SizedBox(height: 28),

        StatsCard(
          icon: Icons.access_time_outlined,
          iconColor: Color(0xFF7A5A4D),
          title: 'NEXT CYCLE',
          titleColor: Color(0xFF7A5A4D),
          value: '04:30',
          unit: 'AM',
          subtitle: 'Scheduled for tomorrow',
          shadowColor: Color(0x227A5A4D),
        ),
      ],
    );
  }
}

class StatsCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final Color titleColor;
  final String value;
  final String unit;
  final String subtitle;
  final Color shadowColor;

  const StatsCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.titleColor,
    required this.value,
    required this.unit,
    required this.subtitle,
    required this.shadowColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 26),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F5),
        borderRadius: BorderRadius.circular(42),
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header Row
          Row(
            children: [
              Icon(icon, size: 30, color: iconColor),

              const SizedBox(width: 12),

              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                  color: titleColor,
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          /// Main Value
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Flexible(
                child: Text(
                  value,
                  style: const TextStyle(
                    fontSize: 72,
                    height: 0.95,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF10170F),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  unit,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF4B524A),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          /// Subtitle
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Color(0xFF4B524A),
            ),
          ),
        ],
      ),
    );
  }
}
