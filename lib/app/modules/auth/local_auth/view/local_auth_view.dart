import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/auth/local_auth/controller/local_auth_controller.dart';
import 'package:paystation/app/modules/auth/login/controllers/login_controller.dart';
import 'package:paystation/app/modules/splashscreen/controllers/splashscreen_controller.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/Color.dart';


class LocalAuthScreen extends GetView<LocalAuthController> {


  @override
  Widget build(BuildContext context) {
    controller.checkBiometrics();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        centerTitle: true,
        title: Text('Biometric Authentication'),
      ),
      body:  Stack(
        children: [
          Container(
            decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/welcome.png'),
                  fit: BoxFit.fill,
                )),
          ),
          Align(
              alignment: Alignment.center,
              child: Padding(
                padding: const EdgeInsets.only(top: 100.0),
                child: Text(
                  'Please verify your local authentication.'.tr,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                  ),
                  textAlign: TextAlign.center,
                ),
              )),
          Align(
              alignment: Alignment.bottomCenter,
              child: GestureDetector(
                onTap: () {

                 controller.checkBiometrics();
                },
                child: Padding(
                  padding: const EdgeInsets.only(left: 20.0, right: 20, bottom: 120),
                  child: Container(
                    width: Get.size.width,
                    decoration: BoxDecoration(color: AppColors.primaryColor, borderRadius: BorderRadius.circular(8)),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 10.0, bottom: 10),
                      child: Text(
                        'Check Fingerprint/Pin Authentication to get login.'.tr,
                        style: TextStyle(fontWeight: FontWeight.normal, fontSize: 16, color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              )),
        ],
      )
    );
  }
}