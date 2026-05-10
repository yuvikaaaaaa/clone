import 'package:isar/isar.dart';

part 'farm_data_model.g.dart';

@Collection()
class FarmDataModel {
  Id id = Isar.autoIncrement;

  late DateTime timestamp;
  late double soilMoisture; // 0-100%
  late double waterTankLevel; // 0-100%
  late int waterTankLiters;
  late String weatherCondition;
  late double temperature;
  late int humidity;
  late double windSpeed;
  late String fieldStatus; // Optimal, Monitor, Critical
  late String lastUpdated;

  FarmDataModel({
    required this.timestamp,
    required this.soilMoisture,
    required this.waterTankLevel,
    required this.waterTankLiters,
    required this.weatherCondition,
    required this.temperature,
    required this.humidity,
    required this.windSpeed,
    required this.fieldStatus,
    required this.lastUpdated,
  });

  // Factory for creating dummy/mock data
  factory FarmDataModel.dummy() {
    return FarmDataModel(
      timestamp: DateTime.now(),
      soilMoisture: 65.0,
      waterTankLevel: 78.0,
      waterTankLiters: 3900,
      weatherCondition: 'Partly Cloudy',
      temperature: 28.5,
      humidity: 68,
      windSpeed: 12.5,
      fieldStatus: 'Optimal',
      lastUpdated: DateTime.now().toString(),
    );
  }
}
