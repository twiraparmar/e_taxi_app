import 'dart:math';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../main.dart';

Future<void> showNotification({String? title, required String body}) async {
  const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
    'trip', // Unique ID for the notification channel
    'Trip Status', // Name of the channel (for display in settings)
    channelDescription:
        'This is a notification channel to notify updates about trip',
    // Channel description
    importance: Importance.max,
    // Notification importance level
    priority: Priority.high,
    // Priority
    ticker: 'ticker',
    playSound: true,
  );

  const DarwinNotificationDetails darwinDetails = DarwinNotificationDetails(
    sound: 'default',
  );

  const NotificationDetails notificationDetails =
      NotificationDetails(android: androidDetails, iOS: darwinDetails);
  int id = Random().nextInt(1000);

  await flutterLocalNotificationsPlugin.show(
    id, // Notification ID (should be unique)
    title, // Notification title
    body, // Notification body
    notificationDetails,
  );
}
