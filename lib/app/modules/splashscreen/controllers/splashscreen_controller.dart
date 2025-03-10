import 'dart:async';
import 'package:local_auth/local_auth.dart';
import 'package:device_information/device_information.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/app/services/auth_service.dart';

class SplashscreenController extends GetxController {
  //TODO: Implement SplashscreenController


  final count = 0.obs;
  final LocalAuthentication auth = LocalAuthentication();
  var isAuthenticated = false.obs;
  var canCheckBiometrics = false.obs;
  @override
  Future<void> onInit() async {
    print('called');

    Timer(Duration(seconds: 3), () {
  //  Get.offAllNamed(Routes.CHECK_PHONE_NUMBER);
       Get.toNamed(Routes.LOCALAUTH);
      // Get.toNamed(Routes.LOGIN);

    });

    super.onInit();
  }



  @override
  void onReady() {
    super.onReady();
  }


}
