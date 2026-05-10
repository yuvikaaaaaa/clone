import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TankLevelCard extends StatelessWidget {
  final int tankLevel;
  final int maxCapacity;
  final String lastFillText;

  const TankLevelCard({
    super.key,
    this.tankLevel = 8200,
    this.maxCapacity = 10000,
    this.lastFillText = '2 days ago',
  });

  double get fillPercentage => tankLevel / maxCapacity;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 224),
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFFE8EDE0),
        borderRadius: BorderRadius.circular(48),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// =========================
          /// TANK INDICATOR
          /// =========================
          Container(
            width: 64,
            height: 160,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFDCE2D4),
              borderRadius: BorderRadius.circular(40),
            ),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeInOut,
                width: double.infinity,
                height: 144 * fillPercentage,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF0F6DA8), Color(0xFF005B94)],
                  ),
                  borderRadius: BorderRadius.circular(32),
                ),
              ),
            ),
          ),

          const SizedBox(width: 32),

          /// =========================
          /// CONTENT
          /// =========================
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// HEADER
                Row(
                  children: [
                    Icon(
                      Icons.water_drop_outlined,
                      size: 34,
                      color: Color(0xFF0D6599),
                    ),

                    const SizedBox(width: 10),

                    const Flexible(
                      child: Text(
                        'Tank Level',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Color(0xFF3B4036),
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// LEVEL
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          _formatNumber(tankLevel),
                          style: const TextStyle(
                            color: Color(0xFF0B120B),
                            fontSize: 72,
                            height: 1,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 8),

                    const Padding(
                      padding: EdgeInsets.only(bottom: 10),
                      child: Text(
                        'L',
                        style: TextStyle(
                          color: Color(0xFF51564B),
                          fontSize: 38,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                /// LAST FILL
                Text(
                  'Last fill: $lastFillText',
                  style: const TextStyle(
                    color: Color(0xFF757B70),
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatNumber(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => ',',
    );
  }
}
