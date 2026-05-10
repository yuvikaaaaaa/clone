import 'package:flutter/material.dart';

class AttentionNeededCard extends StatelessWidget {
  const AttentionNeededCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 240),
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(48),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFDAD6), Color(0xFFE3EBDC)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Triangle Warning Icon
          Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(size: const Size(70, 62), painter: TrianglePainter()),
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text(
                  '!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                    height: 1,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Title
          const Text(
            'Attention\nNeeded',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 42,
              height: 1,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0B1F14),
            ),
          ),

          const SizedBox(height: 18),

          // Subtitle
          const Text(
            'One or more fields require\nimmediate water supply',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              height: 1.5,
              fontWeight: FontWeight.w500,
              color: Color(0xFF4A544B),
            ),
          ),
        ],
      ),
    );
  }
}

/// Triangle Painter
class TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD32F2F)
      ..style = PaintingStyle.fill;

    final path = Path();

    path.moveTo(size.width / 2, 0); // top
    path.lineTo(0, size.height); // left
    path.lineTo(size.width, size.height); // right
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
