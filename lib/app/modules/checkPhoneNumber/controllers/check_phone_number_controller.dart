import 'package:device_information/device_information.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/checkPhoneNumber/controllers/interface.dart';
import 'package:paystation/app/modules/checkPhoneNumber/repo/interface.dart';
import 'package:paystation/app/modules/checkPhoneNumber/repo/number_check_repositories.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/app/services/location_service.dart';
import 'package:paystation/common/ui.dart';
// import 'package:sms_autofill/sms_autofill.dart';

class CheckPhoneNumberController extends GetxController implements CheckPhoneNumberControllerInterface {
  //TODO: Implement CheckPhoneNumberController
  final NumberCheckRepositoryInterface _checkRepositoryInterface = NumberCheckRepository();
  late TextEditingController textEditingController;
  final simOperator = ''.obs;
  late GlobalKey<FormState> mobileFormKey;

  final imei = ''.obs;
  final imeiLoaded = false.obs;

  final isChecked = false.obs;

  final isValidPhone = false.obs;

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
      String platformVersion = await DeviceInformation.platformVersion;
      imei.value = await DeviceInformation.deviceIMEINumber;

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
    if (mobileFormKey.currentState!.validate()) {
      mobileFormKey.currentState!.save();
      if (Get.find<LocationService>().imei.value.isEmpty) {
        await Get.find<LocationService>().getDeviceInfo();
      }
      if (Get.find<LocationService>().imei.value.isNotEmpty) {
        Ui.customLoaderDialog();
        _checkRepositoryInterface.checkNumberDuplicacy(textEditingController.text).then((resp) {
          print(resp['result']);
          print(resp['message']);

          if (resp['result'] == 1) {
            Get.back();
            print('CheckPhoneNumberController.checkNumberDuplicacy:${Get.find<AuthService>().alreadyLogged.isTrue}');

            // bypass otp isFalse
            if (Get.find<AuthService>().alreadyLogged.isTrue) {
              Get.offAllNamed(Routes.LOGIN, arguments: textEditingController.text);
            } else {
              Get.toNamed(Routes.PHONE_VERIFICATION_WTIH_O_T_P, arguments: {
                'mobileNumber': textEditingController.text,
                'isRegistered': resp['result'].toString(),
                'selectedServiceTypeId': '',
              });
            }
          } else {
            Get.back();
            Get.toNamed(Routes.SIGNUP_SERVICE_FEE, arguments: {'mobileNumber': textEditingController.text, 'isRegistered': resp['result'].toString()});
          }
          //  Get.toNamed(Routes.SIGNUP);
        });
      }
    }
  }
}
