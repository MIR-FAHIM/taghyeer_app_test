import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:new_version_plus/new_version_plus.dart';
import 'package:paystation/app/models/user_model.dart';
import 'package:paystation/app/modules/auth/checkPhoneNumber/controllers/interface.dart';
import 'package:paystation/app/modules/auth/checkPhoneNumber/repo/interface.dart';
import 'package:paystation/app/modules/auth/checkPhoneNumber/repo/number_check_repositories.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/app/services/location_service.dart';
import 'package:paystation/common/ui.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class CheckPhoneNumberController extends GetxController
    implements CheckPhoneNumberControllerInterface {
  //TODO: Implement CheckPhoneNumberController
  final NumberCheckRepositoryInterface _checkRepositoryInterface =
      NumberCheckRepository();
  late TextEditingController textEditingController;
  final simOperator = ''.obs;
  late GlobalKey<FormState> mobileFormKey;
  final userData = UserModel().obs;
  final imei = ''.obs;
  final imeiLoaded = false.obs;

  final isChecked = false.obs;
  final isCheckedPayment = false.obs;

  final isValidPhone = false.obs;
  final hidePassword = false.obs;
  final hideConfirmPassword = false.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    mobileFormKey = GlobalKey<FormState>();
    textEditingController = TextEditingController();
    await getDeviceInfo();
  }

  @override
  getDeviceInfo() async {
    try {
      imei.value ='12345678';
      print("Device IMEI/Identifier: ${imei.value}");


      print('imei: ${imei.value}');
    } on PlatformException {
      print('Failed to get platform version.');
    }
  }

  // Future getCurrentPhoneNumber() async {
  //   try {
  //     final autoFill = SmsAutoFill();
  //     final phone = await autoFill.hint;
  //
  //     textEditingController.text = phone!.replaceAll('+88', '');
  //
  //     for (var item in simOperators) {
  //       print(item.title);
  //       if (textEditingController.text.length > 3) {
  //         if (textEditingController.text.substring(0, 3) == item.title) {
  //           print(textEditingController.text.substring(0, 3) == item.title);
  //           simOperator.value = item.image!;
  //         }
  //       }
  //     }
  //   } on PlatformException catch (e) {
  //     print('Failed to get mobile number because of: ${e.message}');
  //   }
  // }

  @override
  Future checkNumberDuplicacy() async {
    advancedStatusCheck();
    print("i am here dupli");
    if (mobileFormKey.currentState!.validate()) {
      mobileFormKey.currentState!.save();
      if (kIsWeb) {
        Ui.customLoaderDialog();
        _checkRepositoryInterface
            .checkNumberDuplicacy(textEditingController.text)
            .then((resp) {
          print(resp['result']);
          print(resp['message']);

          if (resp['registered_without_password'] == 1) {
            print('i am here in without pass______01782084852_____');
            Get.toNamed(Routes.NID_IMAGE_UPLOAD_REG);
          } else {
            print('i am here in with pass_________');
            if (resp['result'] == 1) {
              print("i am here dupli4444");
              Get.back();
              print(
                  'CheckPhoneNumberController.checkNumberDuplicacy:${Get.find<AuthService>().alreadyLogged.isTrue}');
              //01789691101

              // bypass otp isFalse
              if (Get.find<AuthService>().alreadyLogged.isTrue) {
                print("i am here dupli555555");
                Get.offAllNamed(Routes.LOGIN,
                    arguments: textEditingController.text);
              } else {
                Get.offAllNamed(Routes.LOGIN,
                    arguments: textEditingController.text);
              }
            } else {
              print("my number is ${userData.value.customerMobileNumber}");
              Get.back();
              Get.toNamed(Routes.SIGNUP);
              //Get.toNamed(Routes.SIGNUP_SERVICE_FEE, arguments: {'mobileNumber': textEditingController.text, 'isRegistered': resp['result'].toString()});
            }
          }
        });

      } else {
        if (Get.find<LocationService>().imei.value.isEmpty) {
          print("i am here dupli111");
          await Get.find<LocationService>().getDeviceInfo();
          print("i am here dupli222");
        }
        if (Get.find<LocationService>().imei.value.isNotEmpty) {
          print("i am here dupli333");
          Ui.customLoaderDialog();
          _checkRepositoryInterface
              .checkNumberDuplicacy(textEditingController.text)
              .then((resp) {
            print(resp['result']);
            print(resp['message']);
            if (resp['registered_without_password'] == 1) {
              print('i am here in without pass______01782453214_____');
              Get.toNamed(Routes.NID_IMAGE_UPLOAD_REG, arguments: [resp['acc_no']]);
             // Get.toNamed(Routes.ADD_PASS_REG, arguments: [resp['acc_no']]);
            } else {
              if (resp['result'] == 1) {
                print("i am here dupli4444");
                Get.back();
                print(
                    'CheckPhoneNumberController.checkNumberDuplicacy:${Get.find<AuthService>().alreadyLogged.isTrue}');
                //01789691101

                // bypass otp isFalse
                if (Get.find<AuthService>().alreadyLogged.isTrue) {
                  print("i am here dupli555555");
                  Get.offAllNamed(Routes.LOGIN,
                      arguments: textEditingController.text);
                } else {
                  if (resp['otp_check'] == 1) {
                    print("i am here dupli7777775");
                    Get.offAllNamed(Routes.LOGIN,
                        arguments: textEditingController.text);
                  } else {
                    print("i am here dupli666666");
                    Get.toNamed(Routes.PHONE_VERIFICATION_WTIH_O_T_P,
                        arguments: {
                          'mobileNumber': textEditingController.text,
                          'isRegistered': resp['result'].toString(),
                          'selectedServiceTypeId': '',
                        });
                  }
                }
              } else {
                // print("my number is ${userData.value.customerMobileNumber}");
                // Get.back();
                Get.toNamed(Routes.SIGNUP);
                // Get.toNamed(Routes.PHONE_VERIFICATION_WTIH_O_T_P, arguments: {
                //   'mobileNumber': textEditingController.text,
                //   'isRegistered': resp['result'].toString(),
                //   'selectedServiceTypeId': '',
                // });
                //Get.toNamed(Routes.SIGNUP_SERVICE_FEE, arguments: {'mobileNumber': textEditingController.text, 'isRegistered': resp['result'].toString()});
              }
            }
          });
        }
      }
    }
  }

  advancedStatusCheck() async {
    print("hle broooooo");
//09613828482
    final newVersion = NewVersionPlus(
      //iOSId: 'com.google.Vespa',
      androidId: 'com.payplus.merchant',
    );
    var status = await newVersion.getVersionStatus();
    print("version status ${status!.appStoreLink}");
    print(
        "version update ${status.canUpdate}, local version is ${status.localVersion}");
    if (status.canUpdate == true) {
      print("update av");
      newVersion.showUpdateDialog(
        // launchMode: LaunchMode.externalApplication,
        context: Get.context!,
        allowDismissal: true,
        versionStatus: status,
        dialogTitle: 'Update Available!',
        dialogText: 'Upgrade  ${status.localVersion} to ${status.storeVersion}',
      );
    }
  }
}
