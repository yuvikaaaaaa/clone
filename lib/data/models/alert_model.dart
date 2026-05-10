import 'package:isar/isar.dart';

part 'alert_model.g.dart';

@Collection()
class AlertModel {
  Id id = Isar.autoIncrement;

  late String title;
  late String description;
  late String severity; // critical, warning, info
  late String icon;
  late DateTime timestamp;
  late bool isActive;
  late String actionable; // start_irrigation, refill_tank, none
  late bool isResolved;

  AlertModel({
    required this.title,
    required this.description,
    required this.severity,
    required this.icon,
    required this.timestamp,
    this.isActive = true,
    this.actionable = 'none',
    this.isResolved = false,
  });

  // Dummy data factory
  factory AlertModel.dummyCritical() {
    return AlertModel(
      title: 'Dry Soil Warning',
      description: 'Soil moisture dropped to 28%. Start irrigation soon.',
      severity: 'critical',
      icon: '🔴',
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      isActive: true,
      actionable: 'start_irrigation',
    );
  }

  factory AlertModel.dummyWarning() {
    return AlertModel(
      title: 'Rain Alert',
      description: 'Heavy rain expected in 2 hours. Stop irrigation.',
      severity: 'warning',
      icon: '🌧️',
      timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
      isActive: true,
    );
  }

  factory AlertModel.dummyInfo() {
    return AlertModel(
      title: 'Optimal Conditions',
      description: 'Weather and soil conditions are perfect!',
      severity: 'info',
      icon: '✅',
      timestamp: DateTime.now().subtract(const Duration(hours: 3)),
      isActive: false,
    );
  }
}
