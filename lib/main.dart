import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:paystation/app/modules/settings/controllers/language_controller.dart';
import 'package:paystation/app/modules/settings/controllers/settings_controller.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/app/services/firebase_messaging_service.dart';
import 'package:paystation/app/services/location_service.dart';
import 'package:paystation/app/services/settings_service.dart';
import 'package:paystation/app/services/translation_service.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/service/sharedpref_service.dart';
import 'app/routes/app_pages.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

String type = '';

Future<void> backgroundHander(RemoteMessage message) async {
  if (message.data.isNotEmpty) {
    type = message.data['notification_type'] != '' &&
            message.data['notification_type'] != null
        ? message.data['notification_type'].toString()
        : message.data['notification_sub_type'].toString();
    print('backgroundHander 4:${message.data['notification_type']}');
  }
}

///remove
const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // title
    // 'This channel is used for important notifications.', // description
    importance: Importance.high,
    playSound: true);
//
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

///remove

initServices() async {
  Get.log('starting services ...');
  await GetStorage.init();
  if (kIsWeb) {
  } else {
    await Firebase.initializeApp();
    // await Get.putAsync(() => FireBaseMessagingService().init());
    // FirebaseMessaging.onBackgroundMessage(backgroundHander);
    //
    // ///remove
    // await flutterLocalNotificationsPlugin
    //     .resolvePlatformSpecificImplementation<
    //         AndroidFlutterLocalNotificationsPlugin>()
    //     ?.createNotificationChannel(channel);
  }

  ///remove
  ///
  await Get.putAsync<SettingsService>(() async => SettingsService());
  await Get.putAsync<SettingsController>(() async => SettingsController());
  await Get.putAsync<LanguageController>(() async => LanguageController());
  await Get.putAsync<LocationService>(() async => LocationService());
  await Get.putAsync<AuthService>(() async => AuthService());
  await Get.putAsync(() => TranslationService().init());

  Get.log('All services started...');
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreff.to.initial();
  await initServices();
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      defaultTransition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 800),
      title: "PayStation Merchant",
      theme: ThemeData(
        appBarTheme: AppBarTheme(
            iconTheme: IconThemeData(color: Colors.white),
            centerTitle: true,
            backgroundColor: AppColors.primaryColor,
            titleTextStyle: TextStyle(color: Colors.white)),
        primarySwatch: Colors.blue,
        primaryColor: AppColors.themeAppColor,
      ),
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: Get.find<TranslationService>().supportedLocales(),
      translationsKeys: Get.find<TranslationService>().translations,
      locale: Get.find<SettingsService>().getLocale(),
      fallbackLocale: Get.find<TranslationService>().fallbackLocale,
    ),
  );
}
