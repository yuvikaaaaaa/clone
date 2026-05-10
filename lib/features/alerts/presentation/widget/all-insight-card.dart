import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/theme/image.dart';

class AIInsightCard extends StatelessWidget {
  const AIInsightCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 420),
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE7ECDD),
        borderRadius: BorderRadius.circular(48),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Top Blue Bar
          Container(
            height: 14,
            margin: const EdgeInsets.symmetric(horizontal: 38),
            decoration: const BoxDecoration(
              color: Color(0xFF005F99),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(14)),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(34, 34, 34, 34),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Header Row
                Row(
                  children: [
                    /// AI Icon
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFD6DFDA),
                        shape: BoxShape.circle,
                      ),
                      child: SvgPicture.asset(AppImages.brain),
                    ),

                    const SizedBox(width: 22),

                    /// AI Insight Text
                    const Text(
                      'AI INSIGHT',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                        color: Color(0xFF005F99),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 42),

                /// Main Heading
                const Text(
                  'Suggested: Water\nfor 1 hour today',
                  style: TextStyle(
                    fontSize: 34,
                    height: 1.2,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF10170F),
                  ),
                ),

                const SizedBox(height: 28),

                /// Description
                const Text(
                  'Based on upcoming heat\npatterns and current soil\nsaturation levels in Field A.',
                  style: TextStyle(
                    fontSize: 20,
                    height: 1.5,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF495148),
                  ),
                ),

                const SizedBox(height: 40),

                /// Bottom Cards
                Row(
                  children: [
                    Expanded(
                      child: _buildInfoCard(
                        title: 'Temperature',
                        value: '32°C',
                      ),
                    ),

                    const SizedBox(width: 18),

                    Expanded(
                      child: _buildInfoCard(
                        title: 'Evaporation',
                        value: 'High',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({required String title, required String value}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 15),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F4F4),
        borderRadius: BorderRadius.circular(34),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF4B524A),
            ),
          ),

          const SizedBox(height: 18),

          Text(
            value,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: Color(0xFF10170F),
            ),
          ),
        ],
      ),
    );
  }
}
