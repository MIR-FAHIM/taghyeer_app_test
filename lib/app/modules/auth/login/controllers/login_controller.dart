
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';
import 'package:paystation/app/models/customer_model.dart';
import 'package:paystation/app/modules/auth/checkPhoneNumber/controllers/check_phone_number_controller.dart';
import 'package:paystation/app/modules/auth/login/repo/auth_repositories.dart';
import 'package:paystation/app/modules/auth/login/repo/interface.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/Color.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/ui.dart';
import 'package:paystation/service/sharedpref_service.dart';

class LoginController extends GetxController {
  //TODO: Implement LoginController
  final AuthRepositoryInterface _authRepositoryInterface = AuthRepository();
  final mobileNumber = ''.obs;
  final imeiNumber = ''.obs;
  final password = ''.obs;
  final deviceToken = ''.obs;
  final hidePassword = true.obs;
  final LocalAuthentication auth = LocalAuthentication();
  var isAuthenticated = false.obs;
  var canCheckBiometrics = false.obs;
  late GlobalKey<FormState> loginFormKey;
  @override
  void onInit() {
    mobileNumber.value = Get.arguments ?? '';
    loginFormKey = GlobalKey<FormState>();
    imeiNumber.value = Get.put(CheckPhoneNumberController()).imei.value;
    getDeviceInfo();
    //printSimCardsData();
    // sendUssdRequest();
    super.onInit();
  }

  getDeviceInfo() async {
    try {

      imeiNumber.value = '12345678';

      print(imeiNumber.value);
    } on PlatformException {
      print('Failed to get platform version.');
    }
  }

  void login() async {
    if (loginFormKey.currentState!.validate()) {

      loginFormKey.currentState!.save();
      if (kIsWeb) {
        Ui.customLoaderDialog();
        _authRepositoryInterface
            .userLogin(mobileNumber.value, password.value, imeiNumber.value)
            .then((resp) {
          if (resp['result'] == 'success') {
            CustomerModel model = CustomerModel.fromJson(resp);
            Get.find<AuthService>().setUser(model);
            SharedPreff.to.prefss
                .setString("logindate", DateTime.now().toString());
            Get.offAllNamed(Routes.ROOT);
          } else {
            Get.back();
            Get.showSnackbar(
                Ui.ErrorSnackBar(message: resp['message'], title: 'Error'.tr));
          }
        });
      } else {
      //  await Get.find<FireBaseMessagingService>().setDeviceToken();
        Ui.customLoaderDialog();
        _authRepositoryInterface
            .userLogin(mobileNumber.value, password.value, imeiNumber.value)
            .then((resp) {
          if (resp['result'] == 'success') {
            Get.find<AuthService>().setFirstLoggedOrNot(true);
            CustomerModel model = CustomerModel.fromJson(resp);
            Get.find<AuthService>().setUser(model);
            AuthRepository().sendDeviceToken(
                model.customerCode.toString(), deviceToken.value);
            print('deviceToken : $deviceToken.value');
            SharedPreff.to.prefss
                .setString("logindate", DateTime.now().toString());
            Get.offAllNamed(Routes.ROOT);
          }else if(resp['result'] == 'fail'){
            Get.showSnackbar(
                Ui.ErrorSnackBar(message:resp['Request_Status'], title: 'Error'.tr));
          } else {
            Get.back();
            if(resp['Request_Status'] == 'Invalid Information Provided'){
              Get.showSnackbar(
                  Ui.ErrorSnackBar(message:resp['Request_Status'], title: 'Error'.tr));
            }else{
              Get.showSnackbar(
                  Ui.ErrorSnackBar(message: resp['message'], title: 'Error'.tr));
            }

          }
        });
      }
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
