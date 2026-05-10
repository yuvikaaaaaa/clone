import 'package:flutter/material.dart';

class IrrigationControlSection extends StatelessWidget {
  final VoidCallback? onStartTap;
  final VoidCallback? onStopTap;

  final String nextSchedule;
  final String lastSession;

  const IrrigationControlSection({
    super.key,
    this.onStartTap,
    this.onStopTap,
    this.nextSchedule = 'Tomorrow, 05:30 AM',
    this.lastSession = '45 mins • 2,400L used',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// =========================
        /// TITLE
        /// =========================
        const Text(
          'IRRIGATION CONTROL',
          style: TextStyle(
            color: Color(0xFF889183), //#889183
            fontSize: 20,
            letterSpacing: 6,
            fontWeight: FontWeight.w700,
          ),
        ),

        const SizedBox(height: 28),

        /// =========================
        /// START BUTTON
        /// =========================
        _ActionButton(
          text: 'START WATER',
          backgroundColor: const Color(0xFF117B1D),
          textColor: Colors.white,
          icon: Icons.play_arrow_rounded,
          iconColor: Colors.white,
          onTap: onStartTap,
        ),

        const SizedBox(height: 24),

        /// =========================
        /// STOP BUTTON
        /// =========================
        _ActionButton(
          text: 'STOP WATER',
          backgroundColor: const Color(0xFFE4E9DA),
          textColor: const Color(0xFFC91818),
          icon: Icons.stop_rounded,
          iconColor: const Color(0xFFC91818),
          onTap: onStopTap,
        ),

        const SizedBox(height: 42),

        /// =========================
        /// NEXT SCHEDULE CARD
        /// =========================
        _InfoCard(
          icon: Icons.access_time_rounded,
          iconColor: const Color(0xFF117B1D),
          title: 'Next Schedule',
          subtitle: nextSchedule,
        ),

        const SizedBox(height: 24),

        /// =========================
        /// LAST SESSION CARD
        /// =========================
        _InfoCard(
          icon: Icons.history_rounded,
          iconColor: const Color(0xFF0D6AA2),
          title: 'Last Session',
          subtitle: lastSession,
        ),
      ],
    );
  }
}

/// ======================================
/// ACTION BUTTON
/// ======================================

class _ActionButton extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final IconData icon;
  final Color iconColor;
  final VoidCallback? onTap;

  const _ActionButton({
    required this.text,
    required this.backgroundColor,
    required this.textColor,
    required this.icon,
    required this.iconColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(48),
        onTap: onTap,
        child: Ink(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 34, vertical: 32),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(48),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// ICON CIRCLE
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: iconColor, width: 3),
                ),
                child: Icon(icon, color: iconColor, size: 34),
              ),

              const SizedBox(width: 24),

              Flexible(
                child: Text(
                  text,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ======================================
/// INFO CARD
/// ======================================

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;

  const _InfoCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xFFE8EDE0),
        borderRadius: BorderRadius.circular(42),
      ),
      child: Row(
        children: [
          /// ICON
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: const Color(0xFFF5F3F4),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 14,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Icon(icon, color: iconColor, size: 48),
          ),

          const SizedBox(width: 24),

          /// TEXT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF11150E),
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF485044),
                    fontSize: 20,
                    height: 1.4,
                    fontWeight: FontWeight.w500,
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
