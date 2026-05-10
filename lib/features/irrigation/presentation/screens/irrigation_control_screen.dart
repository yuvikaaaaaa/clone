import 'package:flutter/material.dart';
import 'package:jalkrishi_ai/core/widgets/adaptive_scaffold.dart';

import '../widgets/currently-watering-card.dart';
import '../widgets/operational.dart';
import '../widgets/upcoming-rotations-card.dart';
import '../widgets/weather-cards.dart';

class IrrigationControlScreen extends StatefulWidget {
  const IrrigationControlScreen({super.key});

  @override
  State<IrrigationControlScreen> createState() =>
      _IrrigationControlScreenState();
}

class _IrrigationControlScreenState extends State<IrrigationControlScreen> {
  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      showAppHeader: true,
      title: 'Supercool Coder\'s Farm',
      currentIndex: 1,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const CurrentlyWateringCard(),
            const SizedBox(height: 20),
            OperationalModeCard(),
            const SizedBox(height: 20),
            WeatherMoistureCard(),
            const SizedBox(height: 20),
            UpcomingRotationsCard(),
          ],
        ),
      ),
    );
  }
}
