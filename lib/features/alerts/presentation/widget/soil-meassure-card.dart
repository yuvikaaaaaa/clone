import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:jalkrishi_ai/core/theme/image.dart';

class SoilMoistureWarningCard extends StatelessWidget {
  const SoilMoistureWarningCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 320),
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F1E8),
        borderRadius: BorderRadius.circular(48),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          /// Left Red Border Accent
          Positioned(
            left: 0,
            top: 24,
            bottom: 0,
            child: Container(
              width: 24,
              decoration: const BoxDecoration(
                color: Color(0xFFC91414),
                borderRadius: BorderRadius.horizontal(
                  // make the circular from left side not right side
                  left: Radius.circular(40),
                  // right: Radius.circular(10),
                ),
              ),
            ),
          ),

          /// Main Content
          Padding(
            padding: const EdgeInsets.fromLTRB(56, 36, 36, 36),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Top Row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Warning Icon
                    SvgPicture.asset(AppImages.grain),
                    const Spacer(),

                    /// Urgent Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFC91414),
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: const Text(
                        'URGENT',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 42),

                /// Title
                const Text(
                  'Warning: Low soil\nmoisture (20%)',
                  style: TextStyle(
                    fontSize: 32,
                    height: 1.2,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFFA4000F),
                  ),
                ),

                const SizedBox(height: 22),

                /// Subtitle
                const Text(
                  'Water needed in Field A',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFFB13A42),
                  ),
                ),

                const SizedBox(height: 42),

                /// Action Button
                SizedBox(
                  width: double.infinity,
                  height: 78,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      elevation: 8,
                      backgroundColor: const Color(0xFF1E7D22),
                      shadowColor: Colors.black26,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                    icon: const Icon(
                      Icons.water_drop_rounded,
                      size: 34,
                      color: Colors.white,
                    ),
                    label: const Text(
                      'Start watering now',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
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
