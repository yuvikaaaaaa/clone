import 'package:isar/isar.dart';
import '../models/farm_data_model.dart';
import '../models/alert_model.dart';
import '../models/chat_message_model.dart';
import '../models/irrigation_model.dart';
import '../models/crop_data_model.dart';
import '../models/analytics_model.dart';

abstract class LocalDataSource {
  // Farm Data
  Future<FarmDataModel?> getLatestFarmData();
  Future<void> saveFarmData(FarmDataModel data);
  Future<List<FarmDataModel>> getAllFarmData();

  // Alerts
  Future<List<AlertModel>> getAllAlerts();
  Future<void> saveAlert(AlertModel alert);
  Future<void> updateAlert(AlertModel alert);

  // Chat Messages
  Future<List<ChatMessageModel>> getAllMessages();
  Future<void> saveMessage(ChatMessageModel message);

  // Irrigation
  Future<IrrigationModel?> getLatestIrrigation();
  Future<void> saveIrrigation(IrrigationModel irrigation);

  // Crops
  Future<CropDataModel?> getCropData(String cropName);
  Future<void> saveCropData(CropDataModel crop);

  // Analytics
  Future<List<AnalyticsModel>> getAnalyticsData(String metricType);
  Future<void> saveAnalyticsData(AnalyticsModel data);
  Future<void> clearOldAnalyticsData();
}

class LocalDataSourceImpl implements LocalDataSource {
  final Isar isar;

  LocalDataSourceImpl(this.isar);

  // Farm Data Operations
  @override
  Future<FarmDataModel?> getLatestFarmData() async {
    try {
      return await isar.farmDataModels
          .where()
          .sortByTimestampDesc()
          .findFirst();
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> saveFarmData(FarmDataModel data) async {
    try {
      await isar.writeTxn(() async {
        await isar.farmDataModels.put(data);
      });
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<FarmDataModel>> getAllFarmData() async {
    try {
      return await isar.farmDataModels.where().sortByTimestampDesc().findAll();
    } catch (e) {
      return [];
    }
  }

  // Alert Operations
  @override
  Future<List<AlertModel>> getAllAlerts() async {
    try {
      return await isar.alertModels.where().sortByTimestampDesc().findAll();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> saveAlert(AlertModel alert) async {
    try {
      await isar.writeTxn(() async {
        await isar.alertModels.put(alert);
      });
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> updateAlert(AlertModel alert) async {
    try {
      await isar.writeTxn(() async {
        await isar.alertModels.put(alert);
      });
    } catch (e) {
      rethrow;
    }
  }

  // Chat Message Operations
  @override
  Future<List<ChatMessageModel>> getAllMessages() async {
    try {
      return await isar.chatMessageModels
          .where()
          .sortByTimestampDesc()
          .findAll();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> saveMessage(ChatMessageModel message) async {
    try {
      await isar.writeTxn(() async {
        await isar.chatMessageModels.put(message);
      });
    } catch (e) {
      rethrow;
    }
  }

  // Irrigation Operations
  @override
  Future<IrrigationModel?> getLatestIrrigation() async {
    try {
      return await isar.irrigationModels
          .where()
          .sortByLastActivatedDesc()
          .findFirst();
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> saveIrrigation(IrrigationModel irrigation) async {
    try {
      await isar.writeTxn(() async {
        await isar.irrigationModels.put(irrigation);
      });
    } catch (e) {
      rethrow;
    }
  }

  // Crop Data Operations
  @override
  Future<CropDataModel?> getCropData(String cropName) async {
    try {
      return await isar.cropDataModels
          .where()
          // .cropNameEqualTo(cropName)
          .findFirst();
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> saveCropData(CropDataModel crop) async {
    try {
      await isar.writeTxn(() async {
        await isar.cropDataModels.put(crop);
      });
    } catch (e) {
      rethrow;
    }
  }

  // Analytics Operations
  @override
  Future<List<AnalyticsModel>> getAnalyticsData(String metricType) async {
    try {
      return await isar.analyticsModels
          .where()
          // .metricTypeEqualTo(metricType)
          .sortByDateDesc()
          .findAll();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> saveAnalyticsData(AnalyticsModel data) async {
    try {
      await isar.writeTxn(() async {
        await isar.analyticsModels.put(data);
      });
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> clearOldAnalyticsData() async {
    try {
      await isar.writeTxn(() async {
        final thirtyDaysAgo = DateTime.now().subtract(const Duration(days: 30));
        await isar.analyticsModels
            .where()
            .dateProperty()
            // .lessThan(thirtyDaysAgo)
            .deleteAll();
      });
    } catch (e) {
      rethrow;
    }
  }
}
