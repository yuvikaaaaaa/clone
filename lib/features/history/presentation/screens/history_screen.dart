import 'package:flutter/material.dart';
import 'package:jalkrishi_ai/core/widgets/adaptive_scaffold.dart';
import '../../../../core/theme/app_colors.dart';
import '../widget/AnalyticsSection.dart';
import '../widget/WeeklySummaryCard.dart';
import '../widget/recent-activity-card.dart';
import '../widget/state-sections.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      showAppHeader: true,
      currentIndex: 4,
      title: "History",
      body: SingleChildScrollView(
        child: Column(
          children: [
            WeeklySummaryCard(),
            SizedBox(height: 20),
            DashboardStatsSection(),
            SizedBox(height: 20),
            AnalyticsSection(),
            SizedBox(height: 20),
            RecentActivitiesCard(),
          ],
        ),
      ),
    );
  }
}
