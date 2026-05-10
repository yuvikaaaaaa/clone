import 'package:flutter/material.dart';
import '../../features/ai_assistant/presentation/screens/ai_assistant_screen.dart';
import '../../features/crop_guidance/presentation/screens/crop_guidance_screen.dart';
import '../../features/home/presentation/screens/dashboard_screen.dart';
import '../../features/irrigation/presentation/screens/irrigation_control_screen.dart';
import 'custom-app-header.dart';
import 'custom-bottom-nav-bar.dart';

class AdaptiveScaffold extends StatelessWidget {
  final Widget body;

  /// App Header
  final bool showAppHeader;
  final String? title;
  final String? imagePath;
  final VoidCallback? onLanguageTap;

  /// Navigation
  final int currentIndex;
  final Function(int)? onNavTap;

  const AdaptiveScaffold({
    super.key,
    required this.body,
    this.showAppHeader = false,
    this.title,
    this.imagePath,
    this.onLanguageTap,

    this.currentIndex = 0,
    this.onNavTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    /// =========================
    /// TABLET / DESKTOP
    /// =========================
    if (width >= 600) {
      return Scaffold(
        backgroundColor: const Color(0xFFF6FCEC),
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: currentIndex,
              onDestinationSelected: onNavTap,
              backgroundColor: const Color(0xFFEEFCF3),
              labelType: NavigationRailLabelType.all,
              selectedIconTheme: const IconThemeData(color: Color(0xFF065F46)),
              selectedLabelTextStyle: const TextStyle(
                color: Color(0xFF065F46),
                fontWeight: FontWeight.bold,
              ),
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.home_rounded),
                  label: Text("Home"),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.water_drop_rounded),
                  label: Text("Control"),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.psychology_rounded),
                  label: Text("AI Ask"),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.notifications_rounded),
                  label: Text("Alerts"),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.history_rounded),
                  label: Text("History"),
                ),
              ],
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    /// Optional Header
                    if (showAppHeader)
                      CustomAppHeader(
                        title: title ?? '',
                        imagePath: imagePath ?? '',
                        onLanguageTap: onLanguageTap,
                      ),

                    body,
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    /// =========================
    /// MOBILE
    /// =========================
    return Scaffold(
      backgroundColor: const Color(0xFFF6FCEC),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              /// Optional Header
              if (showAppHeader)
                CustomAppHeader(
                  title: title ?? '',
                  imagePath: imagePath ?? '',
                  onLanguageTap: onLanguageTap,
                ),

              body,
            ],
          ),
        ),
      ),

      /// Custom Bottom Nav
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: currentIndex,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const DashboardScreen()),
              );
              break;

            case 1:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const IrrigationControlScreen(),
                ),
              );
              break;

            case 2:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const AIAssistantScreen()),
              );
              break;

            case 3:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CropGuidanceScreen()),
              );
              break;
          }
        },
      ),
    );
  }
}
