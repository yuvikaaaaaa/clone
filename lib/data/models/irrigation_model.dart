import 'package:isar/isar.dart';

part 'irrigation_model.g.dart';

@Collection()
class IrrigationModel {
  Id id = Isar.autoIncrement;

  late bool isAutoMode;
  late bool isWaterRunning;
  late double waterFlowRate;
  late String startTime;
  late String endTime;
  late DateTime lastActivated;

  IrrigationModel({
    required this.isAutoMode,
    required this.isWaterRunning,
    required this.waterFlowRate,
    required this.startTime,
    required this.endTime,
    required this.lastActivated,
  });

  factory IrrigationModel.dummy() {
    return IrrigationModel(
      isAutoMode: false,
      isWaterRunning: false,
      waterFlowRate: 0.0,
      startTime: '06:00 AM',
      endTime: '08:00 AM',
      lastActivated: DateTime.now(),
    );
  }
}
