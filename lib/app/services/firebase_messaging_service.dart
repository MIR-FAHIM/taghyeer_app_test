import 'package:get/get.dart';

import 'package:flutter_tts/flutter_tts.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:paystation/app/modules/auth/login/controllers/login_controller.dart';

import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/main.dart';
import '../../common/ui.dart';

import 'package:firebase_messaging/firebase_messaging.dart';

class FireBaseMessagingService extends GetxService {
  final FlutterTts _flutterTts = FlutterTts();
  Future<FireBaseMessagingService> init() async {
    firebaseCloudMessagingListeners();
    // await flutterLocalNotificationsPlugin
    //     .resolvePlatformSpecificImplementation<
    //         AndroidFlutterLocalNotificationsPlugin>()
    //     ?.createNotificationChannel(channel);

    var initializationSettingsAndroid = const AndroidInitializationSettings('@drawable/notification_icon');
    var initialzationSettings = InitializationSettings(android: initializationSettingsAndroid);

    flutterLocalNotificationsPlugin.initialize(initialzationSettings, );

    return this;
  }

  AndroidNotificationChannel channel = const AndroidNotificationChannel(
      'high_importance_channel', // id
      'High Importance Notifications', // title
      // 'This channel is used for important notifications.', // description
      importance: Importance.high,
      playSound: true);

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  void firebaseCloudMessagingListeners() {
    ///gives you the message on which user taps
    ///and it opened the app from terminated state
    ///
    ///
    FirebaseMessaging.instance.subscribeToTopic('merchant');
    FirebaseMessaging.instance.getInitialMessage().then((message) async {
      if (message != null) {
        RemoteNotification notification = message.notification!;
        type = message.data['notification_type'] != '' && message.data['notification_type'] != null ? message.data['notification_type'].toString() : message.data['notification_sub_type'].toString();
        print('FireBaseMessagingService.firebaseCloudMessagingListeners :${message.data['notification_type'].toString()}');

        // flutterLocalNotificationsPlugin.show(
        //     message.data.hashCode,
        //     notification.title!,
        //     notification.body!,
        //     NotificationDetails(
        //       android: AndroidNotificationDetails(
        //         channel.id,
        //         channel.name,
        //         // channel.description,
        //         // TODO add a proper drawable resource to android, for now using
        //         //      one that already exists in example app.
        //         // icon: message.notification!.android!.smallIcon,
        //       ),
        //     ));
        // if (type == '') {
        //   if (message.data.isNotEmpty) {
        //     if (message.data['notification_type'].toString() == '1') {
        //       Get.toNamed(Routes.OFFER, arguments: message.data['notification_type'].toString());
        //     }
        //     if (message.data['notification_type'].toString() == '2') {
        //       Get.toNamed(Routes.RECHARGE_REPORT, arguments: message.data['notification_type'].toString());
        //     }
        //     if (message.data['notification_type'].toString() == '3') {
        //       Get.toNamed(Routes.TRANSACTION_HISTORY, arguments: message.data['notification_type'].toString());
        //     }
        //   }
        // }
      }
    });

    FirebaseMessaging.instance.requestPermission(sound: true, badge: true, alert: true);

    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      RemoteNotification notification = message.notification!;
      print(notification.title!);
      print("I am here");

      if(notification.title! == "Bangla QR Payment Received."){
        _speak(notification.body!);
      }

      flutterLocalNotificationsPlugin.show(
          message.data.hashCode,
          notification.title!,
          notification.body!,
          NotificationDetails(
            android: AndroidNotificationDetails(
              channel.id,
              channel.name,
              // channel.description,
              // TODO add a proper drawable resource to android, for now using
              //      one that already exists in example app.
              // icon: message.notification!.android!.smallIcon,
            ),
          ));
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
      RemoteNotification notification = message.notification!;

      if (message.data.isNotEmpty) {
        print('FireBaseMessagingService.firebaseCloudMessagingListeners 3: ${message.data['notification_type'].runtimeType}');
        if (message.data['notification_type'].toString() == '1') {
          Get.toNamed(Routes.OFFER, arguments: message.data['notification_type'].toString());
        } else if (message.data['notification_type'].toString() == '2') {
          Get.toNamed(Routes.RECHARGE_REPORT, arguments: message.data['notification_type'].toString());
        } else if (message.data['notification_type'].toString() == '3') {
          Get.toNamed(Routes.PAYMENT_COLLECTION_HISTORY, arguments: message.data['notification_type'].toString());
        } else if (message.data['notification_type'].toString() == '4') {
          Get.toNamed(Routes.BILLPAY_REPORT, arguments: message.data['notification_type'].toString());
        }
      }
    });
  }

  Future<void> setDeviceToken() async {
    Get.find<LoginController>().deviceToken.value = (await FirebaseMessaging.instance.getToken())!;
  }
  Future<void> _speak(String text) async {
    print("i am talking to you >>>>>>>>>");
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setPitch(1.0);
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.speak(text);
  }
  void onSelectNotification(String? payload) {
    // print(notification.title!);
    Get.toNamed(Routes.NUMBER_CHECK);

    print("object");
    // Map notificationModelMap = jsonDecode(payload!);
  }
}
