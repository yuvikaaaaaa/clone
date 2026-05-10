// import 'package:flutter/material.dart';
// import '../../../../core/theme/app_colors.dart';

// class AlertItem {
//   final String title;
//   final String description;
//   final String icon;
//   final Color color;
//   final AlertSeverity severity;
//   final DateTime time;
//   final bool isActive;

//   AlertItem({
//     required this.title,
//     required this.description,
//     required this.icon,
//     required this.color,
//     required this.severity,
//     required this.time,
//     this.isActive = true,
//   });
// }

// enum AlertSeverity { critical, warning, info }

// class AlertsScreen extends StatefulWidget {
//   const AlertsScreen({super.key});

//   @override
//   State<AlertsScreen> createState() => _AlertsScreenState();
// }

// class _AlertsScreenState extends State<AlertsScreen> {
//   late List<AlertItem> alerts;

//   @override
//   void initState() {
//     super.initState();
//     alerts = [
//       AlertItem(
//         title: 'Dry Soil Warning',
//         description: 'Soil moisture dropped to 28%. Start irrigation soon.',
//         icon: '🔴',
//         color: AppColors.glowRed,
//         severity: AlertSeverity.critical,
//         time: DateTime.now().subtract(const Duration(minutes: 5)),
//         isActive: true,
//       ),
//       AlertItem(
//         title: 'Rain Alert',
//         description: 'Heavy rain expected in 2 hours. Stop irrigation.',
//         icon: '🌧️',
//         color: AppColors.glowBlue,
//         severity: AlertSeverity.warning,
//         time: DateTime.now().subtract(const Duration(minutes: 30)),
//         isActive: true,
//       ),
//       AlertItem(
//         title: 'Low Water Tank',
//         description: 'Tank level at 15%. Refill recommended.',
//         icon: '💧',
//         color: AppColors.glowRed,
//         severity: AlertSeverity.critical,
//         time: DateTime.now().subtract(const Duration(hours: 1)),
//         isActive: true,
//       ),
//       AlertItem(
//         title: 'Pest Alert',
//         description: 'High pest activity detected in your area.',
//         icon: '🐛',
//         color: Colors.orange,
//         severity: AlertSeverity.warning,
//         time: DateTime.now().subtract(const Duration(hours: 2)),
//         isActive: true,
//       ),
//       AlertItem(
//         title: 'Optimal Conditions',
//         description: 'Weather and soil conditions are perfect!',
//         icon: '✅',
//         color: AppColors.glowGreen,
//         severity: AlertSeverity.info,
//         time: DateTime.now().subtract(const Duration(hours: 3)),
//         isActive: false,
//       ),
//     ];
//   }

//   String _formatTime(DateTime time) {
//     final now = DateTime.now();
//     final difference = now.difference(time);

//     if (difference.inMinutes < 1) return 'Just now';
//     if (difference.inMinutes < 60) return '${difference.inMinutes}m ago';
//     if (difference.inHours < 24) return '${difference.inHours}h ago';
//     return '${difference.inDays}d ago';
//   }

//   @override
//   Widget build(BuildContext context) {
//     final criticalAlerts = alerts
//         .where((a) => a.severity == AlertSeverity.critical)
//         .toList();
//     final otherAlerts = alerts
//         .where((a) => a.severity != AlertSeverity.critical)
//         .toList();

//     return SafeArea(
//       child: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             children: [
//               // Header
//               const Text(
//                 'Alerts & Notifications',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 28,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 '${criticalAlerts.length} Critical Alert${criticalAlerts.length != 1 ? 's' : ''}',
//                 style: TextStyle(
//                   color: AppColors.glowRed,
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               const SizedBox(height: 20),

//               // Critical Alerts Section
//               if (criticalAlerts.isNotEmpty) ...[
//                 Align(
//                   alignment: Alignment.centerLeft,
//                   child: Text(
//                     '🚨 Critical',
//                     style: TextStyle(
//                       color: AppColors.glowRed,
//                       fontSize: 14,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 ...criticalAlerts
//                     .map((alert) => _buildAlertCard(alert, isCritical: true))
//                     .toList(),
//                 const SizedBox(height: 20),
//               ],

//               // Other Alerts Section
//               if (otherAlerts.isNotEmpty) ...[
//                 Align(
//                   alignment: Alignment.centerLeft,
//                   child: const Text(
//                     '📢 Other Alerts',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 14,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 ...otherAlerts
//                     .map((alert) => _buildAlertCard(alert, isCritical: false))
//                     .toList(),
//                 const SizedBox(height: 20),
//               ],

//               // Action Buttons
//               if (criticalAlerts.isNotEmpty)
//                 Column(
//                   children: [
//                     const SizedBox(height: 20),
//                     const Divider(color: AppColors.primary),
//                     const SizedBox(height: 20),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: _buildActionButton(
//                             'Start Irrigation',
//                             '💧',
//                             AppColors.glowGreen,
//                             () {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(
//                                   content: Text('Irrigation started'),
//                                 ),
//                               );
//                             },
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: _buildActionButton(
//                             'Refill Tank',
//                             '🚰',
//                             AppColors.transparentSecondary,
//                             () {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(
//                                   content: Text('Reminder set to refill tank'),
//                                 ),
//                               );
//                             },
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               const SizedBox(height: 30),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildAlertCard(AlertItem alert, {required bool isCritical}) {
//     return GestureDetector(
//       onTap: () {
//         showDialog(
//           context: context,
//           builder: (context) => AlertDialog(
//             backgroundColor: AppColors.darkCardBackground,
//             title: Text(
//               alert.title,
//               style: const TextStyle(color: Colors.white),
//             ),
//             content: Text(
//               alert.description,
//               style: const TextStyle(color: AppColors.lightGrey),
//             ),
//             actions: [
//               TextButton(
//                 onPressed: () => Navigator.pop(context),
//                 child: const Text(
//                   'OK',
//                   style: TextStyle(color: AppColors.glowGreen),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 12),
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: AppColors.darkCardBackground,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(
//             color: alert.color.withOpacity(isCritical ? 0.6 : 0.3),
//             width: 2,
//           ),
//           boxShadow: isCritical
//               ? [
//                   BoxShadow(
//                     color: alert.color.withOpacity(0.3),
//                     blurRadius: 16,
//                     spreadRadius: 2,
//                   ),
//                 ]
//               : [],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(
//                   child: Row(
//                     children: [
//                       Container(
//                         width: 40,
//                         height: 40,
//                         decoration: BoxDecoration(
//                           color: alert.color.withOpacity(0.15),
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(
//                             color: alert.color.withOpacity(0.3),
//                           ),
//                         ),
//                         child: Center(
//                           child: Text(
//                             alert.icon,
//                             style: const TextStyle(fontSize: 20),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               alert.title,
//                               style: TextStyle(
//                                 color: alert.color,
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const SizedBox(height: 2),
//                             Text(
//                               _formatTime(alert.time),
//                               style: const TextStyle(
//                                 color: AppColors.lightGrey,
//                                 fontSize: 11,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 if (alert.isActive)
//                   Container(
//                     width: 8,
//                     height: 8,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: alert.color,
//                       boxShadow: [BoxShadow(color: alert.color, blurRadius: 8)],
//                     ),
//                   ),
//               ],
//             ),
//             const SizedBox(height: 8),
//             Text(
//               alert.description,
//               style: const TextStyle(color: AppColors.lightGrey, fontSize: 13),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildActionButton(
//     String label,
//     String icon,
//     Color color,
//     VoidCallback onTap,
//   ) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 12),
//         decoration: BoxDecoration(
//           color: AppColors.tertiaryDark,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: color.withOpacity(0.5), width: 2),
//           boxShadow: [BoxShadow(color: color.withOpacity(0.2), blurRadius: 12)],
//         ),
//         child: Column(
//           children: [
//             Text(icon, style: const TextStyle(fontSize: 20)),
//             const SizedBox(height: 4),
//             Text(
//               label,
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 color: color,
//                 fontSize: 12,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
