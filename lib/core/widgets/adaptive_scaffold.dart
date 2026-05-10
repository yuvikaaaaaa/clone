import 'package:flutter/material.dart';
import '../../features/ai_assistant/presentation/screens/ai_assistant_screen.dart';
import '../../features/home/presentation/screens/home_page_screen.dart';
import '../../features/irrigation/presentation/screens/irrigation_control_screen.dart';
import 'custom-app-header.dart';
import 'custom-bottom-nav-bar.dart';

class AdaptiveScaffold extends StatelessWidget {
  final Widget body;

  /// Header
  final bool showAppHeader;
  final String? title;
  final String? imagePath;
  final VoidCallback? onLanguageTap;

  /// Navigation
  final int currentIndex; // ✅ Make it final

  const AdaptiveScaffold({
    // ✅ Add const constructor
    super.key,
    required this.body,
    this.showAppHeader = false,
    this.title,
    this.currentIndex = 0,
    this.imagePath,
    this.onLanguageTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    if (width >= 600) {
      return Scaffold(
        backgroundColor: const Color(0xFFF6FCEC),
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: currentIndex,
              backgroundColor: const Color(0xFFEEFCF3),
              labelType: NavigationRailLabelType.all,
              selectedIconTheme: const IconThemeData(color: Color(0xFF065F46)),
              selectedLabelTextStyle: const TextStyle(
                color: Color(0xFF065F46),
                fontWeight: FontWeight.bold,
              ),
              onDestinationSelected: (index) {
                _navigate(context, index);
              },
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
                  label: Text("AI"),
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

    return Scaffold(
      backgroundColor: const Color(0xFFF6FCEC),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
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
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: currentIndex,
        onTap: (index) {
          _navigate(context, index);
        },
      ),
    );
  }

  void _navigate(BuildContext context, int index) {
    // ✅ Don't navigate if already on the same tab
    if (index == currentIndex) return;

    Widget screen;

    switch (index) {
      case 0:
        screen = const HomePageScreen();
        break;
      case 1:
        screen = const IrrigationControlScreen();
        break;
      case 2:
        screen = const ComingSoonScreen(
          title: "AI Chat",
          icon: Icons.psychology_rounded,
          currentIndex: 2,
        );
        break;
      case 3:
        screen = const ComingSoonScreen(
          title: "Alerts",
          icon: Icons.notifications_rounded,
          currentIndex: 3,
        );
        break;
      case 4:
        screen = const ComingSoonScreen(
          title: "History",
          icon: Icons.history_rounded,
          currentIndex: 4,
        );
        break;
      default:
        screen = const HomePageScreen();
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }
}

/// =========================
/// COMMON COMING SOON SCREEN
/// =========================
class ComingSoonScreen extends StatelessWidget {
  final String title;
  final IconData icon;
  final int currentIndex;

  const ComingSoonScreen({
    super.key,
    required this.title,
    required this.icon,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      currentIndex: currentIndex,
      title: 'Supercool Coder\'s Farm',
      showAppHeader: true,
      body: SizedBox(
        height: MediaQuery.of(context).size.height * 0.8,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32).withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 52, color: const Color(0xFF2E7D32)),
              ),
              const SizedBox(height: 28),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF101410),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Coming Soon',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF6B7268),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
