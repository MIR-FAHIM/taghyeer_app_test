import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/modules/auth/change_password/controllers/interface.dart';
import 'package:paystation/app/modules/auth/change_password/repo/interface.dart';
import 'package:paystation/app/modules/auth/change_password/repo/password_repo.dart';

import 'package:paystation/app/routes/app_pages.dart';import 'package:paystation/common/Color.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/ui.dart';

class ChangePasswordController extends GetxController implements ChangePasswordControllerInterface {
  //TODO: Implement ChangePasswordController
  final PassRepositoryInterface _passRepositoryInterface = PassRepository();
  final oldPin = ''.obs;
  final newPin = ''.obs;
  late GlobalKey<FormState> pinFormKey;

  final hideOldPin = true.obs;
  final hideNewPIN = true.obs;
  final hideConfirmPIN = true.obs;
  final result = false.obs;

  @override
  Future<void> onInit() async {
    pinFormKey = GlobalKey<FormState>();
    print(await FirebaseMessaging.instance.getToken());
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  changePin() async {
    Ui.customLoaderDialog();
    _passRepositoryInterface.pinChange(oldPin.value, newPin.value).then((resp) {
      Get.back();
      if (resp['Request_Status'] == 'Success') {
        Get.showSnackbar(Ui.SuccessSnackBar(message: 'PIN has been updated'.tr, title: 'Success'.tr));
        String phone = Get.find<AuthService>().currentUser.value.mobileNumber ?? '';
        Get.find<AuthService>().removeCurrentUser();
        Get.offAllNamed(Routes.LOGIN, arguments: phone);
        print("Done");
      } else {
        Get.showSnackbar(Ui.ErrorSnackBar(message: 'Something Went Wrong', title: 'error'.tr));
        print("not done");
      }
    });
  }
}
