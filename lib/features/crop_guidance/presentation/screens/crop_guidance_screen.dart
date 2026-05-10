import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class CropGuidanceScreen extends StatefulWidget {
  const CropGuidanceScreen({super.key});

  @override
  State<CropGuidanceScreen> createState() => _CropGuidanceScreenState();
}

class _CropGuidanceScreenState extends State<CropGuidanceScreen> {
  String selectedCrop = 'Rice';

  final Map<String, Map<String, dynamic>> cropData = {
    'Rice': {
      'icon': '🌾',
      'color': const Color(0xFF7CB342),
      'soilType': 'Alluvial, Clay',
      'waterNeeds': '1000-1500 mm',
      'season': 'Monsoon',
      'fertilizers': ['Urea: 100 kg/ha', 'DAP: 50 kg/ha', 'Potash: 30 kg/ha'],
      'tips': [
        '• Keep 5cm water level during growing',
        '• Apply nitrogen in 3 splits',
        '• Watch for pests in July-August',
      ],
    },
    'Wheat': {
      'icon': '🌽',
      'color': const Color(0xFF8D6E63),
      'soilType': 'Loam, Sandy Loam',
      'waterNeeds': '400-500 mm',
      'season': 'Rabi (Winter)',
      'fertilizers': ['Urea: 120 kg/ha', 'DAP: 60 kg/ha', 'Potash: 40 kg/ha'],
      'tips': [
        '• Sow in November for best yield',
        '• Irrigate 4-5 times during season',
        '• Harvest in March-April',
      ],
    },
    'Sugarcane': {
      'icon': '🍬',
      'color': const Color(0xFF9CCC65),
      'soilType': 'Loamy, Well-drained',
      'waterNeeds': '1200-1500 mm',
      'season': 'Year-round',
      'fertilizers': ['Urea: 150 kg/ha', 'DAP: 80 kg/ha', 'Potash: 60 kg/ha'],
      'tips': [
        '• Plant during rainy season',
        '• Regular weeding required',
        '• Harvest after 10-12 months',
      ],
    },
    'Groundnut': {
      'icon': '🥜',
      'color': const Color(0xFFD4A574),
      'soilType': 'Sandy, Well-drained',
      'waterNeeds': '400-600 mm',
      'season': 'Summer',
      'fertilizers': ['Urea: 25 kg/ha', 'DAP: 40 kg/ha', 'Potash: 20 kg/ha'],
      'tips': [
        '• Plant in March-April',
        '• Harvest after 120-150 days',
        '• Good for crop rotation',
      ],
    },
  };

  @override
  Widget build(BuildContext context) {
    final selectedData = cropData[selectedCrop]!;

    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Header
              const Text(
                'Crop Guidance',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Get personalized crop advice',
                style: TextStyle(color: AppColors.secondary, fontSize: 14),
              ),
              const SizedBox(height: 24),

              // Crop Selection Tabs
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: cropData.keys.map((crop) {
                    final isSelected = crop == selectedCrop;
                    return GestureDetector(
                      onTap: () => setState(() => selectedCrop = crop),
                      child: Container(
                        margin: const EdgeInsets.only(right: 12),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? selectedData['color']
                              : AppColors.tertiaryDark,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? selectedData['color']
                                : AppColors.primaryDark.withOpacity(0.3),
                            width: 2,
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              cropData[crop]!['icon'],
                              style: const TextStyle(fontSize: 20),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              crop,
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 24),

              // Crop Info
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.tertiaryDark,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: (selectedData['color'] as Color).withOpacity(0.3),
                    width: 2,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          selectedData['icon'],
                          style: const TextStyle(fontSize: 32),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                selectedCrop,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                selectedData['season'],
                                style: TextStyle(
                                  color: selectedData['color'],
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildInfoRow('🌍 Soil Type', selectedData['soilType']),
                    const SizedBox(height: 12),
                    _buildInfoRow('💧 Water Needs', selectedData['waterNeeds']),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Fertilizer Recommendations
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.tertiaryDark,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.primaryDark.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Text('🌱', style: TextStyle(fontSize: 20)),
                        SizedBox(width: 8),
                        Text(
                          'Fertilizer Schedule',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ...(selectedData['fertilizers'] as List<String>)
                        .asMap()
                        .entries
                        .map((entry) {
                          return Padding(
                            padding: EdgeInsets.only(
                              bottom:
                                  entry.key ==
                                      (selectedData['fertilizers'] as List)
                                              .length -
                                          1
                                  ? 0
                                  : 12,
                            ),
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.tertiaryDark,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: AppColors.primaryDark.withOpacity(0.2),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: AppColors.primaryDark,
                                    ),
                                    child: Center(
                                      child: Text(
                                        '${entry.key + 1}',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    entry.value,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        })
                        .toList(),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Farming Tips
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.tertiaryDark,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.tertiaryDark.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Text('💡', style: TextStyle(fontSize: 20)),
                        SizedBox(width: 8),
                        Text(
                          'Farming Tips',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ...(selectedData['tips'] as List<String>)
                        .map(
                          (tip) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Text(
                              tip,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppColors.tertiaryDark, fontSize: 13),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
