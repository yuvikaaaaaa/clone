import 'package:isar/isar.dart';

part 'crop_data_model.g.dart';

@Collection()
class CropDataModel {
  Id id = Isar.autoIncrement;

  late String cropName; // Rice, Wheat, Sugarcane, Groundnut
  late String soilType;
  late String waterNeeds;
  late String season;
  late String icon;
  late DateTime selectedDate;

  // Fertilizers (comma-separated for simplicity)
  late String fertilizers;

  // Tips (comma-separated)
  late String tips;

  CropDataModel({
    required this.cropName,
    required this.soilType,
    required this.waterNeeds,
    required this.season,
    required this.icon,
    required this.selectedDate,
    required this.fertilizers,
    required this.tips,
  });

  factory CropDataModel.dummyRice() {
    return CropDataModel(
      cropName: 'Rice',
      soilType: 'Alluvial, Clay',
      waterNeeds: '1000-1500 mm',
      season: 'Monsoon',
      icon: '🌾',
      selectedDate: DateTime.now(),
      fertilizers: 'Urea: 100 kg/ha|DAP: 50 kg/ha|Potash: 30 kg/ha',
      tips:
          'Keep 5cm water level during growing|Apply nitrogen in 3 splits|Watch for pests in July-August',
    );
  }
}
