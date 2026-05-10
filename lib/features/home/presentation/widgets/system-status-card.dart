import 'package:flutter/material.dart';

class SystemStatusCard extends StatelessWidget {
  final String status;
  final String title;
  final String subtitle;

  const SystemStatusCard({
    super.key,
    required this.status,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2E8B34), Color(0xFF4B9A4C)],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          /// Decorative Shape
          Positioned(
            right: -20,
            top: -10,
            bottom: -10,
            child: ClipPath(
              clipper: _TriangleClipper(),
              child: Container(
                width: 160,
                color: Colors.black.withOpacity(0.08),
              ),
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Status Row
              Row(
                children: [
                  Container(
                    width: 18,
                    height: 18,
                    decoration: const BoxDecoration(
                      color: Color(0xFF0D6B78),
                      shape: BoxShape.circle,
                    ),
                  ),

                  const SizedBox(width: 14),

                  Text(
                    status.toUpperCase(),
                    style: const TextStyle(
                      color: Color(0xFFCBE7C7),
                      fontSize: 18,
                      letterSpacing: 4,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// Main Title
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 64,
                  height: 1,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 26),

              /// Subtitle
              Text(
                subtitle,
                style: const TextStyle(
                  color: Color(0xFFD8EAD3),
                  fontSize: 20,
                  height: 1.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Triangle Decorative Shape
class _TriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(size.width, 0);
    path.lineTo(0, size.height);
    path.lineTo(size.width, size.height);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
