import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:workmanager/workmanager.dart';

class NotificationServices {
  static final FlutterLocalNotificationsPlugin notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> initNotifications() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initializationSettings =
        InitializationSettings(android: initializationSettingsAndroid);
    await notificationsPlugin.initialize(settings: initializationSettings);
  }

  static Future<void> showNotitcation() async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
          'hourly_task_channel',
          'Hourly Updates',
          importance: Importance.max,
          priority: Priority.high,
        );

    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
    );
    await notificationsPlugin.show(
      id: 0,
      title: "Square Repositories",
      body: "Check out the latest repositories from Square!",
      notificationDetails: platformChannelSpecifics,
    );
  }
}

@pragma("vm:entry-point")
void callbackDispatcher() {
  Workmanager().executeTask((task, input) async {
    await NotificationServices.initNotifications();
    await NotificationServices.showNotitcation();
    return Future.value(true);
  });
}
