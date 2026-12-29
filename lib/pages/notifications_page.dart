// import 'package:flutter/material.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:library_system/core/resources/app_sizes.dart';
// import 'package:library_system/core/theme/app_colors.dart';

// class NotificationsPage extends StatefulWidget {
//   final RemoteMessage? message;

//   const NotificationsPage({super.key, this.message});

//   @override
//   State<NotificationsPage> createState() => _NotificationsPageState();
// }

// class _NotificationsPageState extends State<NotificationsPage> {
//   final List<Map<String, dynamic>> notifications = [];

//   @override
//   void initState() {
//     super.initState();

//     if (widget.message?.notification != null) {
//       notifications.add({
//         'title':
//             widget.message!.notification!.title ??
//             'notifications.new_notification'.tr(),
//         'body': widget.message!.notification!.body ?? '',
//         'time': 'notifications.just_now'.tr(),
//         'isRead': false,
//       });
//     }

//     FirebaseMessaging.onMessage.listen((RemoteMessage newMessage) {
//       if (newMessage.notification != null && mounted) {
//         setState(() {
//           notifications.insert(0, {
//             'title':
//                 newMessage.notification!.title ??
//                 'notifications.new_notification'.tr(),
//             'body': newMessage.notification!.body ?? '',
//             'time': 'notifications.just_now'.tr(),
//             'isRead': false,
//           });
//         });
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final colors = Theme.of(context).colorScheme;
//     final isDark = Theme.of(context).brightness == Brightness.dark;

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'notifications.notifications'.tr(),
//           style: const TextStyle(fontWeight: FontWeight.bold),
//         ),
//         actions: [
//           if (notifications.any((item) => item['isRead'] == false))
//             TextButton(
//               onPressed: () {
//                 setState(() {
//                   for (var item in notifications) {
//                     item['isRead'] = true;
//                   }
//                 });
//               },
//               child: Text(
//                 'notifications.mark_all_read'.tr(),
//                 style: TextStyle(
//                   color: colors.primary,
//                   fontSize: AppSizes.size12,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//         ],
//       ),
//       body: notifications.isEmpty
//           ? Center(
//               child: Padding(
//                 padding: const EdgeInsets.all(AppSizes.size24),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(
//                       Icons.notifications_off_outlined,
//                       size: AppSizes.size75,
//                       color: colors.outline,
//                     ),
//                     const SizedBox(height: AppSizes.size16),
//                     Text(
//                       'notifications.no_notifications'.tr(),
//                       style: TextStyle(
//                         fontSize: AppSizes.size18,
//                         fontWeight: FontWeight.bold,
//                         color: colors.onSurface,
//                       ),
//                     ),
//                     const SizedBox(height: AppSizes.size8),
//                     Text(
//                       'notifications.no_notifications_subtitle'.tr(),
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: AppSizes.size14,
//                         color: isDark ? AppColors.cream : AppColors.grey2,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             )
//           : ListView.builder(
//               padding: const EdgeInsets.all(AppSizes.size16),
//               itemCount: notifications.length,
//               itemBuilder: (context, index) {
//                 final item = notifications[index];
//                 final bool isRead = item['isRead'];

//                 return InkWell(
//                   onTap: () {
//                     setState(() {
//                       item['isRead'] = true;
//                     });
//                   },
//                   child: Container(
//                     margin: const EdgeInsets.only(bottom: AppSizes.size12),
//                     padding: const EdgeInsets.all(AppSizes.size14),
//                     decoration: BoxDecoration(
//                       color: isRead
//                           ? (isDark
//                                 ? AppColors.darkSurface
//                                 : AppColors.surfaceContainerLow)
//                           : (isDark
//                                 ? AppColors.darkSurface.withOpacity(0.8)
//                                 : AppColors.surfaceContainer),
//                       borderRadius: BorderRadius.circular(AppSizes.size16),
//                       border: Border.all(
//                         color: isRead ? colors.outline : colors.primary,
//                       ),
//                     ),
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         CircleAvatar(
//                           radius: AppSizes.size22,
//                           backgroundColor: AppColors.gold.withOpacity(0.15),
//                           child: const Icon(
//                             Icons.notifications_active,
//                             color: AppColors.gold,
//                           ),
//                         ),
//                         const SizedBox(width: AppSizes.size12),

//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     child: Text(
//                                       item['title'],
//                                       style: TextStyle(
//                                         fontWeight: isRead
//                                             ? FontWeight.w600
//                                             : FontWeight.bold,
//                                         fontSize: AppSizes.size15,
//                                         color: colors.onSurface,
//                                       ),
//                                     ),
//                                   ),
//                                   if (!isRead)
//                                     Container(
//                                       width: AppSizes.size8,
//                                       height: AppSizes.size8,
//                                       decoration: BoxDecoration(
//                                         color: colors.secondary,
//                                         shape: BoxShape.circle,
//                                       ),
//                                     ),
//                                 ],
//                               ),
//                               const SizedBox(height: AppSizes.size6),
//                               Text(
//                                 item['body'],
//                                 style: TextStyle(
//                                   fontSize: AppSizes.size13,
//                                   color: isDark
//                                       ? AppColors.cream
//                                       : AppColors.onSurfaceVariant,
//                                 ),
//                               ),
//                               const SizedBox(height: AppSizes.size8),
//                               Text(
//                                 item['time'],
//                                 style: TextStyle(
//                                   fontSize: AppSizes.size11,
//                                   color: isDark
//                                       ? AppColors.putty
//                                       : AppColors.earthy,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),

//                         IconButton(
//                           icon: const Icon(
//                             Icons.delete_outline,
//                             color: AppColors.error,
//                             size: AppSizes.size20,
//                           ),
//                           onPressed: () {
//                             setState(() {
//                               notifications.removeAt(index);
//                             });
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }
