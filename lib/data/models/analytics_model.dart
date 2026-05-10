import 'package:isar/isar.dart';

part 'analytics_model.g.dart';

@Collection()
class AnalyticsModel {
  Id id = Isar.autoIncrement;

  late String metricType; // moisture, water, temperature
  late DateTime date;
  late double value;
  late String day;

  AnalyticsModel({
    required this.metricType,
    required this.date,
    required this.value,
    required this.day,
  });

  factory AnalyticsModel.dummy(
    String type,
    DateTime date,
    double value,
    String day,
  ) {
    return AnalyticsModel(metricType: type, date: date, value: value, day: day);
  }
}
