import 'dart:async';

import 'package:device_information/device_information.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/app/services/auth_service.dart';

class SplashscreenController extends GetxController {
  //TODO: Implement SplashscreenController

  final count = 0.obs;

  @override
  Future<void> onInit() async {
    print('called');

    Timer(Duration(seconds: 3), () {
      if (Get.find<AuthService>().used.value) {
        if (Get.find<AuthService>().isAuth) {
          Get.offAllNamed(Routes.ROOT);
        } else {
          Get.offAllNamed(Routes.CHECK_PHONE_NUMBER);
        }
      } else {
        Get.offAllNamed(Routes.WELCOME);
      }
    });

    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }
}
