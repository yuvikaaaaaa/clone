import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AnalyticsSection extends StatelessWidget {
  const AnalyticsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        DailyWaterUsageCard(),
        SizedBox(height: 28),
        MoistureTrendCard(),
      ],
    );
  }
}

/// ================= DAILY WATER USAGE =================

class DailyWaterUsageCard extends StatelessWidget {
  const DailyWaterUsageCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18),
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: const Color(0xFFE8EDE0),
        borderRadius: BorderRadius.circular(42),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Title
          const Text(
            'Daily Water\nUsage',
            style: TextStyle(
              fontSize: 34,
              height: 1.2,
              fontWeight: FontWeight.w800,
              color: Color(0xFF121811),
            ),
          ),

          const SizedBox(height: 10),

          /// Subtitle + Legend
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Text(
                  'Usage patterns over the last\n7 days',
                  style: TextStyle(
                    fontSize: 18,
                    height: 1.5,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF4A5148),
                  ),
                ),
              ),

              Row(
                children: const [
                  CircleAvatar(radius: 7, backgroundColor: Color(0xFF005F99)),
                  SizedBox(width: 8),
                  Text(
                    'Liters',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF4A5148),
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 42),

          /// Bar Chart
          SizedBox(
            height: 260,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceBetween,
                maxY: 120,
                borderData: FlBorderData(show: false),
                gridData: FlGridData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 38,
                      getTitlesWidget: (value, meta) {
                        final days = [
                          'Mon',
                          'Tue',
                          'Wed',
                          'Thu',
                          'Fri',
                          'Sat',
                          'Sun',
                        ];

                        return Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Text(
                            days[value.toInt()],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF4A5148),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                barGroups: [
                  _bar(0, 60),
                  _bar(1, 75),
                  _bar(2, 55),
                  _bar(3, 95),
                  _bar(4, 80),
                  _bar(5, 100),
                  _bar(6, 88),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static BarChartGroupData _bar(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          width: 22,
          borderRadius: BorderRadius.circular(12),
          color: const Color(0xFF005F99),
        ),
      ],
    );
  }
}

/// ================= MOISTURE TREND =================

class MoistureTrendCard extends StatelessWidget {
  const MoistureTrendCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18),
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: const Color(0xFFE8EDE0),
        borderRadius: BorderRadius.circular(42),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Title
          const Text(
            'Moisture Trend',
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              color: Color(0xFF121811),
            ),
          ),

          const SizedBox(height: 10),

          /// Subtitle
          const Text(
            'Soil saturation levels (%)',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Color(0xFF4A5148),
            ),
          ),

          const SizedBox(height: 36),

          /// Line Chart
          SizedBox(
            height: 220,
            child: LineChart(
              LineChartData(
                minX: 0,
                maxX: 6,
                minY: 0,
                maxY: 100,
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                gridData: FlGridData(
                  drawVerticalLine: false,
                  horizontalInterval: 25,
                  getDrawingHorizontalLine: (_) {
                    return FlLine(
                      color: const Color(0xFFD3D8CC),
                      strokeWidth: 1,
                      dashArray: [4, 4],
                    );
                  },
                ),
                lineBarsData: [
                  LineChartBarData(
                    isCurved: true,
                    color: const Color(0xFF0B6B1F),
                    barWidth: 5,
                    dotData: FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      color: const Color(0x220B6B1F),
                    ),
                    spots: const [
                      FlSpot(0, 22),
                      FlSpot(1, 38),
                      FlSpot(2, 60),
                      FlSpot(3, 66),
                      FlSpot(4, 52),
                      FlSpot(5, 40),
                      FlSpot(6, 72),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 26),

          /// Footer
          Row(
            children: [
              Container(
                width: 22,
                height: 22,
                decoration: const BoxDecoration(
                  color: Color(0xFF0B6B1F),
                  shape: BoxShape.circle,
                ),
              ),

              const SizedBox(width: 12),

              const Text(
                'Soil Health',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF121811),
                ),
              ),

              const Spacer(),

              const Text(
                'Last update: 5m ago',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF4A5148),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
