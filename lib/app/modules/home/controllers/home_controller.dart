import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paystation/app/models/ad_banner_model.dart';
import 'package:paystation/app/models/dashboardReportModel.dart';
import 'package:paystation/app/models/get_permission_model.dart';
import 'package:paystation/app/modules/account_setting/repo/interface.dart';
import 'package:paystation/app/modules/home/controllers/interface.dart';
import 'package:paystation/app/modules/home/repo/home_repo.dart';
import 'package:paystation/app/modules/home/repo/interface.dart';
import 'package:paystation/app/modules/settings/controllers/language_controller.dart';
import 'package:paystation/app/repositories/operators_repository.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/ui.dart';
import 'package:paystation/service/sharedpref_service.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../account_setting/repo/account_setting_repository.dart';

class HomeController extends GetxController implements HomeControllerInterface {
  //TODO: Implement HomeController
  final HomeCheckRepositoryInterface _homeCheckRepositoryInterface =
      HomeRepository();
  final AccountSettingRepositoryInterface _settingRepositoryInterface =
      AccountSettingRepository();
  final balance = '0.0'.obs;
  final kycStatus = 0.obs;
  final status = false.obs;
  final getPermissionModel = GetPermissionModel().obs;
  final getFeaturePermissionOnCustomerModel = GetPermissionModel().obs;
  final AdBanner = <AdBannerModel>[].obs;
  final AdBannerLoad = false.obs;

  // PickedFile? imageFile = null.obs as PickedFile?;

  // void _openCamera() async {
  //   final pickedFile = await ImagePicker().getImage(
  //     source: ImageSource.camera,
  //   );
  //   // Ui.customLoaderDialog();

  //   imageFile = pickedFile!;

  //   // Navigator.pop(context);
  // }

  // final isAnimation = false.obs;
  // final isBalanceShown = false.obs;
  // final isBalance = true.obs;

  final dashboardReport = DahsboardReportModel().obs;
  @override
  Future<void> onInit() async {
    getLanguageSwitch();
    getAccountData();
    getBalance();
    getAdBanner();
    getAllDisablePermission();
    getFeaturePermissionOnCustomer();
    getDashBoardReport();

    super.onInit();
  }

  Future refreshHome() async {
    getBalance();
    getAdBanner();
    getDashBoardReport();
  }

  @override
  getLanguageSwitch() {
    if (Get.find<LanguageController>().locale.value == 'en_US') {
      status.value = true;
    } else {
      status.value = false;
    }
  }

  @override
  getDashBoardReport() async {
    //Ui.customLoaderDialog();
    _homeCheckRepositoryInterface.dashboardData().then((resp) {
      // Get.back();
      dashboardReport.value = resp;
    });
  }

  @override
  getDashBoardWithoutLoadReport() async {
    _homeCheckRepositoryInterface.dashboardData().then((resp) {
      dashboardReport.value = resp;
    });
  }
  getAllDisablePermission() async {
    print("hlw all permission");
    OperatorRepository().getDisablePermission().then((resp) {
      print("My All permission are ${resp.data!.allowMoneyout.toString()}");
      getPermissionModel.value = resp;
    });
  }

  getFeaturePermissionOnCustomer() async {
    print("hlw all permission on customer");
    OperatorRepository().getFeaturePermissionOnCustomer().then((resp) {
      print("My All permission on feature ${resp.data!.allowWithdraw.toString()}");
      getFeaturePermissionOnCustomerModel.value = resp;
    });
  }
  getAccountData() async {
    print("imhere");
    _settingRepositoryInterface.accountInfo().then((resp) {
      print(resp);
      if (resp['status'] == "success") {
        print("kyc is ${resp['data']['kyc']}");
        kycStatus.value = resp['data']['kyc'];
        // if (kycStatus.value != 2) {
        //   Ui.showAwesomeDialog('KYC', 'Your Account is not verified yet..',
        //       Colors.yellow.shade500,
        //       isBarrierDismiss: false, () {
        //     Get.toNamed(Routes.ACCOUNT_SETTING);
        //   }, okay: "Continue");
        // }
      } else if (resp['message'] == "Invalid Token.") {
        Get.find<AuthService>().removeCurrentUser();

        Get.find<AuthService>().setFirstLoggedOrNot(false);
        Get.find<AuthService>().deleteCacheDir();
        Get.find<AuthService>().deleteAppDir();

        SharedPreff.to.prefss.remove("logindate");
        Get.offAllNamed(
          Routes.SPLASHSCREEN,
        );}
    });
  }

  @override
  getBalance() async {
    print("also calling from ps  button");
    _homeCheckRepositoryInterface.balanceCheck().then((resp) {
      if (resp['message'] == "Invalid Token.") {
        Get.find<AuthService>().removeCurrentUser();

        SharedPreff.to.prefss.remove("logindate");
        Get.offAllNamed(
          Routes.SPLASHSCREEN,
        );
      } else {
        balance.value = resp['balance'].toStringAsFixed(2);
        print("sahed");
        print(resp);
      }
    });
  }

  @override
  getAdBanner() async {
    _homeCheckRepositoryInterface.getBanner().then((resp) {
      AdBanner.value = resp;
      AdBannerLoad.value = true;
    });
  }

  // void changeState() async {
  //   // getBalance();

  //   isAnimation.value = true;
  //   isBalance.value = false;

  //   await Future.delayed(
  //       Duration(milliseconds: 800), () => isBalanceShown.value = true);
  //   await Future.delayed(
  //       Duration(seconds: 3), () => isBalanceShown.value = false);
  //   await Future.delayed(
  //       Duration(milliseconds: 200), () => isAnimation.value = false);
  //   await Future.delayed(
  //       Duration(milliseconds: 800), () => isBalance.value = true);
  // }
}
