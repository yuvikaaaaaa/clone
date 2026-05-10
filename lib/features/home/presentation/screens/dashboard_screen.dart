import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/soil_moisture_gauge.dart';
import '../widgets/water_tank_widget.dart';
import '../widgets/weather_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Mock data - in real app, this would come from API
  double soilMoisture = 65.0;
  double waterTankLevel = 78.0;
  int waterTankLiters = 3900;
  String weatherCondition = 'Partly Cloudy';
  double temperature = 28.5;
  int humidity = 68;
  double windSpeed = 12.5;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Good Morning, Farmer! 👋',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Field Status: Optimal',
                    style: TextStyle(
                      // color: AppColors.lightGrey,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            // Main Content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  // Soil Moisture Gauge
                  // SoilMoistureGauge(
                  //   moisture: soilMoisture,
                  //   label: 'Current Status',
                  // ),
                  const SizedBox(height: 20),

                  // Weather Card
                  // WeatherCard(
                  //   condition: weatherCondition,
                  //   temperature: temperature,
                  //   humidity: humidity,
                  //   windSpeed: windSpeed,
                  // ),
                  const SizedBox(height: 20),

                  // Water Tank
                  // WaterTankWidget(
                  //   waterLevel: waterTankLevel,
                  //   liters: waterTankLiters,
                  // ),
                  const SizedBox(height: 20),

                  // Quick Actions
                  _buildQuickActions(),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildActionButton(
                icon: '💧',
                title: 'Start\nIrrigation',
                onTap: () {},
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionButton(
                icon: '🌾',
                title: 'Crop\nGuidance',
                onTap: () {},
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionButton(
                icon: '⚠️',
                title: 'View\nAlerts',
                onTap: () {},
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required String icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          // color: AppColors.darkCardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.primaryDark.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Text(icon, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
