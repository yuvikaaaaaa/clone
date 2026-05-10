import 'package:flutter/material.dart';

class CropHealthCard extends StatelessWidget {
  final String status;
  final String value;

  const CropHealthCard({
    super.key,
    this.status = "CROP STATUS",
    this.value = "HEALTHY",
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2E7D32), Color(0xFF2E8634)],
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: Stack(
          children: [
            /// Decorative Double Triangle
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              child: SizedBox(
                width: 140,
                height: double.infinity,
                child: Stack(
                  children: [
                    /// First Triangle
                    Positioned.fill(
                      child: ClipPath(
                        clipper: _TriangleClipper(startPoint: 0.25),
                        child: Container(color: Colors.black.withOpacity(0.06)),
                      ),
                    ),

                    /// Second Triangle
                    Positioned.fill(
                      child: ClipPath(
                        clipper: _TriangleClipper(startPoint: 0.55),
                        child: Container(color: Colors.black.withOpacity(0.10)),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// Content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 24),
              child: Row(
                children: [
                  /// Left Icon Circle
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.16),
                    ),
                    child: Center(
                      child: Container(
                        width: 58,
                        height: 58,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFC8FFBE),
                        ),
                        child: const Icon(
                          Icons.check_rounded,
                          color: Color(0xFF56975B),
                          size: 38,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 24),

                  /// Text Content
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          status,
                          style: const TextStyle(
                            color: Color(0xFFCDE8C8),
                            fontSize: 18,
                            letterSpacing: 2,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          value,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 40,
                            height: 1,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Triangle Clipper
class _TriangleClipper extends CustomClipper<Path> {
  final double startPoint;

  _TriangleClipper({required this.startPoint});

  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(size.width, 0);
    path.lineTo(size.width * startPoint, size.height);
    path.lineTo(size.width, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
