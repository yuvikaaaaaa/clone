import 'package:flutter/material.dart';
import 'package:jalkrishi_ai/core/widgets/adaptive_scaffold.dart';
import 'package:jalkrishi_ai/features/home/presentation/widgets/crop-health-card.dart';

import '../widgets/irregation-control.dart';
import '../widgets/soil_moisture_gauge.dart';
import '../widgets/water_tank_widget.dart';
import '../widgets/weather_card.dart';

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      showAppHeader: true,
      currentIndex: 0,
      title: 'Supercool Coder\'s Farm',
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              CropHealthCard(status: 'CROP STATUS', value: 'HEALTHY'),
              SizedBox(height: 20),
              SoilMoistureGauge(moisture: 65, label: 'Soil Moisture'),
              SizedBox(height: 20),
              WeatherFieldCard(weatherType: WeatherType.rainy),
              SizedBox(height: 20),
              TankLevelCard(
                tankLevel: 5000,
                maxCapacity: 10000,
                lastFillText: ' 2 days ago',
              ),
              SizedBox(height: 20),
              IrrigationControlSection(
                onStartTap: () {
                  debugPrint('Start Water');
                },
                onStopTap: () {
                  debugPrint('Stop Water');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
