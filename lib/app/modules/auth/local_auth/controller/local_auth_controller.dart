import 'package:device_information/device_information.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';
import 'package:paystation/app/modules/auth/checkPhoneNumber/controllers/check_phone_number_controller.dart';
import 'package:paystation/app/modules/auth/login/repo/auth_repositories.dart';
import 'package:paystation/app/modules/auth/login/repo/interface.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/app/services/firebase_messaging_service.dart';
import 'package:paystation/common/ui.dart';
import 'package:paystation/service/sharedpref_service.dart';

class LocalAuthController extends GetxController {
  //TODO: Implement LoginController

  final LocalAuthentication auth = LocalAuthentication();
  var isAuthenticated = false.obs;
  var canCheckBiometrics = false.obs;



  @override
  void onInit() {



    super.onInit();

  }

  @override
  void onReady() {

    super.onReady();
  }
  Future<void> checkBiometrics() async {
    print("checking ________");
    try {
      bool canCheck = await auth.canCheckBiometrics;
      canCheckBiometrics.value = canCheck;
      if(canCheckBiometrics.value==true){
        authenticate();
      }else{
        print("Error else");
      }
    } catch (e) {
      canCheckBiometrics.value = false;
      print("Error checking biometrics: $e");
    }
  }
  Future<void> authenticate() async {
    try {
      isAuthenticated.value = await auth.authenticate(
        localizedReason: 'Please authenticate to access',
        options: const AuthenticationOptions(
         useErrorDialogs: false,
          stickyAuth: false,
        ),
      );

      if(isAuthenticated.value==true){

        if (Get.find<AuthService>().used.value) {
          if (Get.find<AuthService>().alreadyLogged.value  == true) {
            Get.offAllNamed(Routes.ROOT);
          } else {
            Get.offAllNamed(Routes.CHECK_PHONE_NUMBER);
          }
        } else {
          Get.offAllNamed(Routes.CHECK_PHONE_NUMBER);
         // Get.offAllNamed(Routes.WELCOME);
        }
      }else{
        Get.showSnackbar(Ui.ErrorSnackBar(message: "Auth did not match.", title: 'Error'.tr));
      }

    } catch (e) {
      isAuthenticated.value = false;
      print("Authentication error: $e");
    }
  }
// void printSimCardsData() async {
//   try {
//     SimData simData = await SimDataPlugin.getSimData();
//     for (var s in simData.cards) {
//       print('Serial number: ${s.serialNumber}');
//       print('Serial number: ${s.subscriptionId}');
//       print('Serial number: ${s.carrierName}');
//     }
//   } on PlatformException catch (e) {
//     print("error! code: ${e.code} - message: ${e.message}");
//   }
// }

// makeMyRequest() async {
//   int subscriptionId = 2; // sim card subscription ID
//   String code = "*2#"; // ussd code payload
//   try {
//     String ussdResponseMessage = await UssdService.makeRequest(
//       subscriptionId,
//       code,
//       Duration(seconds: 10), // timeout (optional) - default is 10 seconds
//     );
//     print("succes! message: $ussdResponseMessage");
//   } catch (e) {
//     debugPrint("error! code: ${e} - message: ${e}");
//   }
// }

// Future<void> sendUssdRequest() async {
//   String _requestCode = "*2#";
//   String _responseCode = "";
//   String _responseMessage = "";
//   try {
//     String responseMessage;
//     await Permission.phone.request();
//     if (!await Permission.phone.isGranted) {
//       throw Exception("permission missing");
//     }

//     SimData simData = await SimDataPlugin.getSimData();
//     for (var s in simData.cards) {
//       print('Serial number: ${s.serialNumber}');
//       print('Serial number: ${s.subscriptionId}');
//       print('Serial number: ${s.carrierName}');
//       responseMessage =
//           await UssdService.makeRequest(s.subscriptionId, '*2#');

//       print('ussd: ${responseMessage}');
//       _responseMessage = responseMessage;
//     }
//   } on PlatformException catch (e) {
//     _responseCode = e is PlatformException ? e.code : "";
//     _responseMessage = e.message ?? '';
//   }
// }

}
