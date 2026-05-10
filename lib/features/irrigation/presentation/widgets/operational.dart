import 'package:flutter/material.dart';

class OperationalModeCard extends StatefulWidget {
  const OperationalModeCard({super.key});

  @override
  State<OperationalModeCard> createState() => _OperationalModeCardState();
}

class _OperationalModeCardState extends State<OperationalModeCard> {
  bool isAuto = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: const Color(0xFFE8ECE0),
          borderRadius: BorderRadius.circular(42),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// TITLE
            const Text(
              'Operational\nMode',
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.w800,
                height: 1.1,
                color: Color(0xFF111111),
              ),
            ),

            const SizedBox(height: 12),

            /// SUBTITLE
            const Text(
              'Choose how your\nfields are fed',
              style: TextStyle(
                fontSize: 18,
                height: 1.5,
                fontWeight: FontWeight.w500,
                color: Color(0xFF4B5145),
              ),
            ),

            const SizedBox(height: 28),

            /// TOGGLE
            Center(
              child: Container(
                width: 260,
                height: 72,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFFDCE2D3),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            isAuto = true;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isAuto
                                ? const Color(0xFF2E7D32)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(32),
                          ),
                          child: Text(
                            'Auto',
                            style: TextStyle(
                              color: isAuto
                                  ? Colors.white
                                  : const Color(0xFF4B5145),
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),

                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            isAuto = false;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: !isAuto
                                ? const Color(0xFF2E7D32)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(32),
                          ),
                          child: Text(
                            'Manual',
                            style: TextStyle(
                              color: !isAuto
                                  ? Colors.white
                                  : const Color(0xFF4B5145),
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 40),

            /// START BUTTON
            _buildActionButton(
              title: 'Start Irrigation',
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0C7A19), Color(0xFF2E8F2F)],
              ),
              icon: Icons.water_drop_rounded,
            ),

            const SizedBox(height: 28),

            /// STOP BUTTON
            _buildActionButton(
              title: 'Stop Irrigation',
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFD50000), Color(0xFFB00000)],
              ),
              icon: Icons.stop_rounded,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required String title,
    required Gradient gradient,
    required IconData icon,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 26),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(44),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          /// ICON BOX
          Container(
            width: 45,
            height: 64,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Icon(icon, size: 42, color: Colors.white),
          ),
          const SizedBox(width: 24),

          /// TEXT
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 34,
                height: 1.1,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),

          const Icon(
            Icons.chevron_right_rounded,
            color: Colors.white70,
            size: 40,
          ),
        ],
      ),
    );
  }
}
