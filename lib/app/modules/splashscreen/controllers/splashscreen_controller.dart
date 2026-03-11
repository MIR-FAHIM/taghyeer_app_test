import 'dart:async';
import 'package:local_auth/local_auth.dart';

import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:taghyeer/app/routes/app_pages.dart';
import 'package:taghyeer/app/services/auth_service.dart';


class SplashscreenController extends GetxController {
  //TODO: Implement SplashscreenController



  @override
  Future<void> onInit() async {

    Timer(Duration(seconds: 3), () {

      if(Get.find<AuthService>().alreadyLogged.value == true){
        Get.toNamed(Routes.ROOT);
      }else{
        Get.toNamed(Routes.LOGIN);
      }



    });

    super.onInit();
  }



  @override
  void onReady() {
    super.onReady();
  }


}
