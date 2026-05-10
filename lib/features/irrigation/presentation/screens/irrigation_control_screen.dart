import 'package:flutter/material.dart';
import 'package:jalkrishi_ai/core/widgets/adaptive_scaffold.dart';

import '../widgets/currently-watering-card.dart';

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
      body: Column(CurrentlyWateringCard(), const SizedBox(height: 24)),
    );
  }
}
