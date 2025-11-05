import 'package:avees/app/app_routes.dart';
import 'package:avees/app/theme.dart';
import 'package:avees/firebase_options.dart';
import 'package:avees/strings/strings.dart';
import 'package:avees/utils/shared_preference_utils.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();
// initialise the plugin. app_icon needs to be a added as a drawable resource to the Android head project
const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@drawable/ic_notification');
final DarwinInitializationSettings initializationSettingsDarwin =
    DarwinInitializationSettings();

final InitializationSettings initializationSettings = InitializationSettings(
  android: initializationSettingsAndroid,
  iOS: initializationSettingsDarwin,
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init(keyStorageName);
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // Pass all uncaught "fatal" errors from the framework to Crashlytics
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  // await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(false);
  // var shouldSend = await FirebaseCrashlytics.instance.checkForUnsentReports();
  // Log().d('Firebase Crashlytics initialized $shouldSend');
  // if(shouldSend) {
  //   Log().d('Firebase Crashlytics sending');
  //   await FirebaseCrashlytics.instance.sendUnsentReports();
  // }

  await flutterLocalNotificationsPlugin.initialize(initializationSettings,
      onDidReceiveNotificationResponse: onDidReceiveNotificationResponse);
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoute.launcher,
      translations: Strings(),
      theme: lightTheme,
      // your translations
      locale: Get.deviceLocale,
      // translations will be displayed in that locale
      fallbackLocale: Locale('en'),
      getPages: pages,
    ),
  );
}

void onDidReceiveNotificationResponse(
    NotificationResponse notificationResponse) async {
  final String? payload = notificationResponse.payload;
}
