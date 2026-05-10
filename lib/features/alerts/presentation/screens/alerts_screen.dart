import 'package:flutter/material.dart';
import 'package:jalkrishi_ai/core/widgets/adaptive_scaffold.dart';

import '../widget/all-insight-card.dart';
import '../widget/attention-card.dart';
import '../widget/recent-activity-card.dart';
import '../widget/soil-meassure-card.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      showAppHeader: true,
      currentIndex: 3,
      title: "Alerts",
      body: SingleChildScrollView(
        child: Column(
          children: const [
            // Attention Needed Card
            AttentionNeededCard(),

            SizedBox(height: 20),
            SoilMoistureWarningCard(),
            SizedBox(height: 20),
            AIInsightCard(),
            SizedBox(height: 20),
            RecentActivityCard(),
          ],
        ),
      ),
    );
  }
}
