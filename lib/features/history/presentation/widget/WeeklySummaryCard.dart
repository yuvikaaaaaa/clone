import 'package:flutter/material.dart';

class WeeklySummaryCard extends StatelessWidget {
  const WeeklySummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.fromLTRB(34, 40, 34, 34),
      decoration: BoxDecoration(
        color: const Color(0xFF2E8B2F),
        borderRadius: BorderRadius.circular(52),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header
          const Text(
            'Weekly Summary',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Color(0xFFCBEFC4),
            ),
          ),

          const SizedBox(height: 18),

          /// Main Status
          const Text(
            'OPTIMAL',
            style: TextStyle(
              fontSize: 48,
              height: 1,
              fontWeight: FontWeight.w900,
              letterSpacing: 1,
              color: Color(0xFFCBFFC2),
            ),
          ),

          const SizedBox(height: 34),

          /// Description
          const Text(
            'Your soil moisture is at peak levels for current crop growth. Water consumption decreased by 12% compared to last week.',
            style: TextStyle(
              fontSize: 16,
              height: 1.5,
              fontWeight: FontWeight.w500,
              color: Color(0xFFC8EFC2),
            ),
          ),

          const SizedBox(height: 42),

          /// Bottom Icon Section
          /// Bottom Icon Section
          Center(
            child: Container(
              width: 96,
              height: 108,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0x66A5D6A7), // soft transparent green
                borderRadius: BorderRadius.circular(9999),
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFC8F3BE),
                  borderRadius: BorderRadius.circular(9999),
                ),
                child: const Icon(
                  Icons.water_drop_rounded,
                  size: 40,
                  color: Color(0xFF4F9250),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
