import 'package:flutter/material.dart';
import 'core/responsive/adaptive_layout.dart';
import 'core/theme/app_theme.dart';
import 'features/splash/presentation/screens/splash-screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JalKrishi AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode
          .system, // Default to system theme, can be changed to ThemeMode.light or ThemeMode.dark
      home: const OnboardingScreen(),
    );
  }
}

// ================= HOME SCREEN =================

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AdaptiveLayout(
      mobile: Scaffold(body: const Center(child: Text("Mobile View"))),
      tablet: Scaffold(body: const Center(child: Text("Tablet View"))),
      desktop: const Center(
        child: SizedBox(
          width: 600, // prevent full stretch on desktop
          child: Text("Desktop View"),
        ),
      ),
    );
  }
}
