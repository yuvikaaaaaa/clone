// import 'package:flutter/material.dart';
// import '../../../../core/theme/app_colors.dart';

// class HistoryScreen extends StatefulWidget {
//   const HistoryScreen({super.key});

//   @override
//   State<HistoryScreen> createState() => _HistoryScreenState();
// }

// class _HistoryScreenState extends State<HistoryScreen> {
//   String selectedMetric = 'moisture'; // moisture, water, temperature

//   final Map<String, List<double>> historicalData = {
//     'moisture': [45, 52, 58, 65, 70, 68, 65, 62, 58, 55, 60, 65],
//     'water': [100, 95, 90, 78, 85, 80, 75, 72, 68, 65, 70, 78],
//     'temperature': [22, 23, 24, 26, 28, 30, 31, 32, 30, 28, 26, 24],
//   };

//   final List<String> days = [
//     'Mon',
//     'Tue',
//     'Wed',
//     'Thu',
//     'Fri',
//     'Sat',
//     'Sun',
//     'Mon',
//     'Tue',
//     'Wed',
//     'Thu',
//     'Fri',
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final data = historicalData[selectedMetric]!;
//     final maxValue = data.reduce((a, b) => a > b ? a : b);
//     final minValue = data.reduce((a, b) => a < b ? a : b);
//     final avgValue = data.reduce((a, b) => a + b) / data.length;

//     return SafeArea(
//       child: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             children: [
//               // Header
//               const Text(
//                 'History & Analytics',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 28,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 'Last 12 days of data',
//                 style: TextStyle(color: AppColors.lightGrey, fontSize: 14),
//               ),
//               const SizedBox(height: 24),

//               // Metric Selector
//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Row(
//                   children: [
//                     _buildMetricTab(
//                       'Soil Moisture',
//                       '💧',
//                       'moisture',
//                       AppColors.primaryDark,
//                     ),
//                     const SizedBox(width: 12),
//                     _buildMetricTab(
//                       'Water Tank',
//                       '🚰',
//                       'water',
//                       AppColors.secondaryDark,
//                     ),
//                     const SizedBox(width: 12),
//                     _buildMetricTab(
//                       'Temperature',
//                       '🌡️',
//                       'temperature',
//                       Colors.orange,
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 24),

//               // Stats Cards
//               Row(
//                 children: [
//                   Expanded(
//                     child: _buildStatCard(
//                       'Avg',
//                       '${avgValue.toStringAsFixed(1)}%',
//                       AppColors.glowGreen,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: _buildStatCard(
//                       'Max',
//                       '${maxValue.toStringAsFixed(0)}%',
//                       AppColors.glowBlue,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: _buildStatCard(
//                       'Min',
//                       '${minValue.toStringAsFixed(0)}%',
//                       AppColors.glowRed,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 24),

//               // Chart
//               Container(
//                 padding: const EdgeInsets.all(20),
//                 decoration: BoxDecoration(
//                   color: AppColors.darkCardBackground,
//                   borderRadius: BorderRadius.circular(20),
//                   border: Border.all(
//                     color: AppColors.primaryDark.withOpacity(0.3),
//                     width: 1,
//                   ),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Trend',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     // Simple bar chart
//                     Row(
//                       crossAxisAlignment: CrossAxisAlignment.end,
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: List.generate(data.length, (index) {
//                         final value = data[index];
//                         final height = (value / maxValue) * 150;
//                         final color = selectedMetric == 'moisture'
//                             ? AppColors.primaryDark
//                             : selectedMetric == 'water'
//                             ? AppColors.secondaryDark
//                             : Colors.orange;

//                         return Column(
//                           mainAxisAlignment: MainAxisAlignment.end,
//                           children: [
//                             Container(
//                               width: 20,
//                               height: height,
//                               decoration: BoxDecoration(
//                                 color: color.withOpacity(0.8),
//                                 borderRadius: const BorderRadius.only(
//                                   topLeft: Radius.circular(4),
//                                   topRight: Radius.circular(4),
//                                 ),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: color.withOpacity(0.3),
//                                     blurRadius: 4,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             const SizedBox(height: 8),
//                             Text(
//                               days[index],
//                               style: const TextStyle(
//                                 color: AppColors.lightGrey,
//                                 fontSize: 10,
//                               ),
//                             ),
//                           ],
//                         );
//                       }),
//                     ),
//                     const SizedBox(height: 16),
//                     Text(
//                       '0%                          50%                          100%',
//                       style: TextStyle(color: AppColors.lightGrey, fontSize: 9),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 24),

//               // Detailed Report
//               Container(
//                 padding: const EdgeInsets.all(20),
//                 decoration: BoxDecoration(
//                   color: AppColors.darkCardBackground,
//                   borderRadius: BorderRadius.circular(20),
//                   border: Border.all(
//                     color: AppColors.primaryDark.withOpacity(0.3),
//                     width: 1,
//                   ),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Summary',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     const SizedBox(height: 16),
//                     _buildSummaryRow(
//                       '📊 Data Points',
//                       '${data.length} readings',
//                     ),
//                     const SizedBox(height: 12),
//                     _buildSummaryRow(
//                       '📈 Trend',
//                       data.last > data.first ? 'Increasing ↑' : 'Decreasing ↓',
//                     ),
//                     const SizedBox(height: 12),
//                     _buildSummaryRow('⏱️ Period', 'Last 12 days'),
//                     const SizedBox(height: 12),
//                     _buildSummaryRow('✓ Status', 'Optimal range'),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 20),

//               // Export Button
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.symmetric(vertical: 14),
//                 decoration: BoxDecoration(
//                   color: AppColors.primaryDark,
//                   borderRadius: BorderRadius.circular(12),
//                   boxShadow: [
//                     BoxShadow(
//                       color: AppColors.primaryDark.withOpacity(0.3),
//                       blurRadius: 12,
//                     ),
//                   ],
//                 ),
//                 child: const Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       '📥 Export Report',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 14,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 30),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildMetricTab(String label, String icon, String id, Color color) {
//     final isSelected = selectedMetric == id;
//     return GestureDetector(
//       onTap: () => setState(() => selectedMetric = id),
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
//         decoration: BoxDecoration(
//           color: isSelected ? color : AppColors.darkCardBackground,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(
//             color: isSelected ? color : AppColors.primaryDark.withOpacity(0.3),
//             width: 2,
//           ),
//         ),
//         child: Row(
//           children: [
//             Text(icon, style: const TextStyle(fontSize: 16)),
//             const SizedBox(width: 6),
//             Text(
//               label,
//               style: TextStyle(
//                 color: isSelected ? Colors.white : Colors.white,
//                 fontSize: 12,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildStatCard(String label, String value, Color color) {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: AppColors.darkCardBackground,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: color.withOpacity(0.3), width: 1),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             label,
//             style: const TextStyle(color: AppColors.lightGrey, fontSize: 11),
//           ),
//           const SizedBox(height: 6),
//           Text(
//             value,
//             style: TextStyle(
//               color: color,
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSummaryRow(String label, String value) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           label,
//           style: const TextStyle(color: AppColors.lightGrey, fontSize: 13),
//         ),
//         Text(
//           value,
//           style: const TextStyle(
//             color: Colors.white,
//             fontSize: 13,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//       ],
//     );
//   }
// }
