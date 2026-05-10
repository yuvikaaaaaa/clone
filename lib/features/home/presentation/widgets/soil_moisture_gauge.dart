import 'package:flutter/material.dart';

class SoilMoistureGauge extends StatelessWidget {
  final double moisture;
  final String label;

  const SoilMoistureGauge({
    super.key,
    required this.moisture,
    this.label = 'Soil Moisture',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF0E0),
        borderRadius: BorderRadius.circular(40),
      ),
      child: Column(
        children: [
          /// Header
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.grass_rounded,
                color: Color(0xFF0B7A20),
                size: 28,
              ),

              const SizedBox(width: 10),

              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF3E433D),
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          /// Gauge
          SizedBox(
            width: 260,
            height: 260,
            child: Stack(
              alignment: Alignment.center,
              children: [
                /// Background Circle
                SizedBox(
                  width: 230,
                  height: 230,
                  child: CircularProgressIndicator(
                    value: 1,
                    strokeWidth: 18,
                    valueColor: const AlwaysStoppedAnimation(Color(0xFFE6EADF)),
                    backgroundColor: Color(0xFFE6EADF),
                  ),
                ),

                /// Progress Circle
                SizedBox(
                  width: 230,
                  height: 230,
                  child: CircularProgressIndicator(
                    value: moisture / 100,
                    strokeWidth: 18,
                    strokeCap: StrokeCap.round,
                    valueColor: const AlwaysStoppedAnimation(Color(0xFF04751B)),
                    backgroundColor: Colors.transparent,
                  ),
                ),

                /// Center Content
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${moisture.toInt()}%',
                      style: const TextStyle(
                        color: Color(0xFF0B0F09),
                        fontSize: 72,
                        height: 1,
                        fontWeight: FontWeight.w900,
                      ),
                    ),

                    const SizedBox(height: 18),

                    /// Status Pill
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 26,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD2E1CD),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(
                        _getMoistureStatus(),
                        style: const TextStyle(
                          color: Color(0xFF0A6D1B),
                          fontSize: 20,
                          letterSpacing: 2,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          /// Footer Labels
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'DRY',
                style: TextStyle(
                  color: Color(0xFF8D9386),
                  fontSize: 18,
                  letterSpacing: 3,
                  fontWeight: FontWeight.w700,
                ),
              ),

              Text(
                'WET',
                style: TextStyle(
                  color: Color(0xFF8D9386),
                  fontSize: 18,
                  letterSpacing: 3,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getMoistureStatus() {
    if (moisture < 30) return 'DRY';
    if (moisture < 60) return 'MODERATE';
    return 'OPTIMAL';
  }
}
